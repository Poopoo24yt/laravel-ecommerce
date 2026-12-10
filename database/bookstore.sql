








SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


;
;
;
;











CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;





INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Fiction', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(2, 'Non-Fiction', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(3, 'Fantasy', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(4, 'Romance', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(5, 'Mystery & Thriller', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(6, 'Science & Tech', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(7, 'Self-Help', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(8, 'Children\'s', '2026-12-08 01:04:57', '2026-12-08 01:04:57'),
(9, 'Manga', '2026-12-08 09:11:42', '2026-12-08 09:11:42');







CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;





INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_01_01_000001_create_categories_table', 1),
(5, '2024_01_01_000002_create_products_table', 1);







CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;







CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `format` varchar(30) NOT NULL DEFAULT 'Paperback',
  `pages` smallint(5) UNSIGNED DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `badge` varchar(30) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `reviews_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;





INSERT INTO `products` (`id`, `category_id`, `name`, `author`, `isbn`, `format`, `pages`, `price`, `stock`, `badge`, `rating`, `reviews_count`, `description`, `image`, `created_at`, `updated_at`) VALUES
(21, 9, 'Black Clover Vol.1', 'Yuki Tabata', '1974714764', 'Hardcover', 600, 1200.00, 10, 'New arrival', NULL, 0, 'Black Clover (Japanese: ブラッククローバー, Hepburn: Burakku Kurōbā) is a Japanese manga series written and illustrated by Yūki Tabata. It started in Shueisha\'s shōnen manga magazine Weekly Shōnen Jump in February 2015. The series ran in the magazine until August 2023, after which it moved to Jump Giga in December of that same year and finished in May 2026. Its chapters were collected in 38 tankōbon volumes. Set in a world where people are born with the ability to use magic, the story follows Asta, a young boy without any magic power who is given a rare grimoire that grants him anti-magic abilities. With his fellow mages from the Black Bulls, Asta plans to become the next Wizard King.', 'products/aHfM7H0OuQMQF20MOIclxPQrgMef1fdBeQ8xVXki.jpg', '2026-12-08 01:56:43', '2026-12-08 01:56:43'),
(22, 9, 'Attack on Titan Vol. 1', 'Hajime Isayama', '321412433', 'Paperback', 500, 600.00, 23, 'Bestseller', NULL, 0, 'Attack on Titan (Japanese: 進撃の巨人, Hepburn: Shingeki no Kyojin; lit. \'The Advancing Giant\') is a Japanese manga series written and illustrated by Hajime Isayama. Set in a world where humanity is forced to live in cities surrounded by three enormous walls that protect them from gigantic man-eating humanoids referred to as Titans, the story follows Eren Yeager, an adolescent boy who vows to exterminate the Titans after they bring about the destruction of his hometown and the death of his mother.', 'products/kuscbJe6Y8ErbHtmXIw5KdghEHJcrbldG2poKjy0.jpg', '2026-12-08 02:01:03', '2026-12-08 02:01:03'),
(23, 9, 'Chainsaw Man Vol. 1', 'Tatsuki Fujimoto', '4213125531', 'Hardcover', 341, 1999.99, 5, 'Bestseller', NULL, 0, 'Denji\'s a poor young man who\'ll do anything for money, even hunting down Devils with his pet devil-dog Pochita. He\'s a simple man with simple dreams, drowning under a mountain of debt. But his sad life gets turned upside down when he\'s betrayed by someone he trusts. Now with the power of a Devil inside him, Denji\'s become a whole new man-Chainsaw Man!', 'products/GA9HlBNtiuGX8kbKJ1ZtsE8Xed6uOLhDmd7DxemI.jpg', '2026-12-08 02:04:32', '2026-12-08 02:04:32'),
(24, 9, 'Goodbye Eri', 'Tatsuki Fujimoto', '1241524312', 'Paperback', 300, 600.00, 23, 'New arrival', NULL, 0, 'Goodbye, Eri (Japanese: さよなら絵梨, Hepburn: Sayonara Eri) is a Japanese one-shot web manga written and illustrated by Tatsuki Fujimoto. It was released on the Shōnen Jump+ website in April 2022 and published in print in July 2022.', 'products/ZRBZ2laBAc4ZIIV3Lumy538ps5ar6FWnPcZ0606P.png', '2026-12-08 02:20:23', '2026-12-08 02:20:23'),
(25, 9, 'Death Note Vol. 1', 'Takeshi Obata', '313124521312', 'Paperback', 560, 600.00, 5, 'Bestseller', NULL, 0, 'Death Note (stylized in all caps) is a Japanese manga series written by Tsugumi Ohba and illustrated by Takeshi Obata. It was serialized in Shueisha\'s shōnen manga magazine Weekly Shōnen Jump from December 2003 to May 2006, with its chapters collected in 12 tankōbon volumes. The story follows Light Yagami, a genius high school student who discovers a mysterious notebook, the Death Note. This notebook belonged to the shinigami Ryuk, and writing someone’s name in the pages leads to their death. The series centers on Light\'s use of the Death Note to carry out a worldwide massacre of individuals he deems immoral in an attempt to create a crime-free society, using the alias of a god-like vigilante named Kira. This leads to the efforts of an elite Japanese police task force, led by the enigmatic detective L, to apprehend him.', 'products/PCkAcAuBEjZhEohhycv7VjoPaciXv3bvH95VqRdF.jpg', '2026-12-08 02:26:23', '2026-12-08 02:26:23'),
(26, 9, 'Nana Vol.1', 'Ai Yazawa', '234525244345', 'Paperback', 120, 500.00, 3, 'New arrival', NULL, 0, 'Nana (stylized as NANA) is a Japanese manga series written and illustrated by Ai Yazawa. First published as a two-part prologue in Shueisha\'s monthly shōjo manga magazine Cookie in 1999, Nana was later serialized in the same magazine from May 2000 to May 2009 before going on indefinite hiatus. Its chapters have been collected in 21 tankōbon volumes. The series centers on Nana Osaki and Nana Komatsu, two women who move to Tokyo at the age of 20, with the story focused on Nana O.\'s pursuit for fame and Nana K.\'s pursuit for romance, all while struggling to maintain their friendship.', 'products/TI2x5Fu4L0cyU7memcEbVYNTwBTmWMhj1esONFlU.jpg', '2026-12-08 03:52:38', '2026-12-08 03:52:38'),
(27, 9, 'Naruto Vol.1', 'Masashi Kishimoto', '13143513567', 'Paperback', 90, 600.00, 10, NULL, NULL, 0, 'Naruto[a] is a Japanese manga series written and illustrated by Masashi Kishimoto. It tells the story of Naruto Uzumaki, a young, socially isolated ninja who seeks recognition from his peers and dreams of becoming the Hokage, the leader of his village. The story is told in two parts: the first is set in Naruto\'s pre-teen years (volumes 1–27), and the second in his teens (volumes 28–72).', 'products/UKt7P34RcEsKNWpquPurzxe1dkKel7pEPbvvrBCh.jpg', '2026-12-08 03:57:19', '2026-12-08 03:57:19'),
(28, 9, 'Vinland Saga Vol.10', 'Makoto Yukimura', '7346583454', 'Hardcover', 110, 1200.00, 10, NULL, NULL, 0, 'Vinland Saga (Japanese: ヴィンランド・サガ, Hepburn: Vinrando Saga) is a Japanese anime television series based on Makoto Yukimura\'s manga series Vinland Saga. The first season of the series was produced by Wit Studio and aired in 2019; the second season was produced by MAPPA and aired in 2023. The story follows the life of Thorfinn, who becomes involved with Vikings and war following his father\'s death at the hands of Askeladd. The first season follows the Jomsvikings and Vikings mercenaries in a conflict to find a new king for the Danes, while the second season focuses on a group of slaves living on a farm.', 'products/x30KY8r3VqGDq12g3bcTYvQB2hwuon8X48EZLCXV.jpg', '2026-12-08 03:59:32', '2026-12-08 03:59:32'),
(29, 9, 'Tokyo Ghoul Vol. 14', 'Sui Ishida', '76345345', 'Hardcover', 153, 1200.00, 10, NULL, NULL, 0, 'Tokyo Ghoul (Japanese: 東京喰種トーキョーグール, Hepburn: Tōkyō Gūru) is a Japanese manga series written and illustrated by Sui Ishida. It was serialized in Shueisha\'s seinen manga magazine Weekly Young Jump from September 2011 to September 2014, with its chapters collected in 14 tankōbon volumes. The manga has been licensed for English release in North America by Viz Media.\r\n\r\nThe story is set in an alternate version of Tokyo where humans coexist with ghouls, beings who look like humans but can only survive by eating human flesh. Ken Kaneki is a college student who is transformed into a half-ghoul after an encounter with one of them. He must navigate the complex social and political dynamics between humans and ghouls while struggling to maintain his humanity.', 'products/BgXFhynm52utM4XDCrevh7yTuA60KOzEcIFhQIUP.jpg', '2026-12-08 04:01:50', '2026-12-08 04:01:50'),
(30, 9, 'Jojo Bizarre Adventure Part 3', 'Hirohiko Araki', '3367454523', 'Paperback', 700, 600.00, 70, NULL, NULL, 0, 'Stardust Crusaders (スターダストクルセイダース, Sutādasuto Kuruseidāsu) is the third part of JoJo\'s Bizarre Adventure. It was originally serialized in Weekly Shonen Jump from March 1989 to April 1992 under the title of JoJo\'s Bizarre Adventure Part 3: Jotaro Kujo -Heritage for the Future- (ジョジョの奇妙な冒険 第三部 空条承太郎 ―未来への遺産―), and was collected into seventeen volumes by Jump Comics. The part was initially retitled Stardust Travelers (スターダストトラベラーズ, Sutādasuto Toraberāzu) in the book JOJO A-GO!GO![2] before being corrected to Stardust Crusaders for the Shueisha Jump Remix and bunkoban editions of the manga.[3]\r\nThis content comes from JoJo\'s Bizarre Encyclopedia (https://jojowiki.com), and must be attributed to its authors if you are using it on another wiki or web page, as specified in the license.', 'products/vqyHAa05exGWxkoNQQLqbCOzTrBdR6I2pDwayNUn.jpg', '2026-12-08 04:19:43', '2026-12-08 04:19:43'),
(31, 4, 'Beach Read', 'Emily Henry', '9781984806734', 'Paperback', 400, 525.00, 10, NULL, NULL, 0, 'Augustus Everett is an acclaimed author of literary fiction. January Andrews writes bestselling romance. When she pens a happily ever after, he kills off his entire cast. They\'re polar opposites. In fact, the only thing they have in common is that for the next three months, they\'re living in neighboring beach houses, broke, and bogged down with writer\'s block. Until, one hazy evening, one thing leads to another and they strike a deal designed to get them out of their creative ruts: Augustus will spend the summer writing something happy, and January will pen the next Great American Novel. She\'ll take him on field trips worthy of any rom-com montage, and he\'ll take her to interview surviving members of a backwoods death cult (obviously). Everyone will finish a book and no one will fall in love. Really.', 'products/T5CqSJEC5WVOZ1v70v2xAOHcKKK0zYlwwpTunXae.jpg', '2026-12-08 04:23:35', '2026-12-08 04:23:35'),
(32, 4, 'It ends with us', 'Colleen Hoover', '9781501110368', 'Paperback', 384, 599.00, 10, NULL, NULL, 0, 'Lily Bloom has worked hard to build a new life in Boston after a difficult childhood, eventually opening her own flower shop. When she meets Ryle Kincaid, an assertive and charming neurosurgeon, their connection feels like everything she has ever wanted—despite his strict rule against serious relationships. Just as things begin to turn serious between them, Ryle\'s deeply troubling behavior surfaces, forcing Lily to confront painful memories and the sudden reappearance of Atlas Corrigan, her first love from her teenage years.', 'products/R0cD0wYh6vLEUb1HUSQe2AHeOPPm4P9JoXSK2uZM.jpg', '2026-12-08 04:24:20', '2026-12-08 04:24:20'),
(33, 4, 'Love and Other Words', 'Christina Lauren', '9781508253433', 'Audiobook', NULL, 695.00, 76, NULL, NULL, 0, 'Macy Sorensen is settling into an ambitious if emotionally tepid routine: work hard as a new pediatrics resident, plan her wedding to an older, financially secure man, and keep her head down and heart tucked away. But when she runs into Elliot Petropoulos—the first and only love of her life—the careful bubble she’s constructed begins to dissolve. Once upon a time, Elliot was Macy’s entire world, growing from her awkward bookish friend into the man who coaxed her heart open after the loss of her mother—only to break it on the very night he declared his love for her. Told in alternating timelines between Then and Now, the story unravels the decade-old secret that tore them apart and whether their love can survive the truth.', 'products/mxAft6ecVxXYXVPmXc2ZbAZaVyjKJRsGRYUGvJtr.jpg', '2026-12-08 04:26:19', '2026-12-08 04:26:19'),
(34, 4, 'Me Before You', 'Jojo Moyes', '9780143124542', 'eBook', 366, 349.00, 56, NULL, NULL, 0, 'Louisa Clark is an ordinary girl living an exceedingly ordinary life—steady boyfriend, close family—who has never been farther afield than their tiny village. She takes a badly needed job working for ex–Master of the Universe Will Traynor, who is wheelchair-bound after an accident. Will has always lived a huge life—big deals, extreme sports, worldwide travel—and now he’s pretty sure he cannot live the way he is. Will is acerbic, moody, bossy—but Lou refuses to treat him with kid gloves, and soon his happiness means more to her than she expected. When she learns that Will has shocking plans of his own, she sets out to show him that life is still worth living.', 'products/BQrZ1dy10CW6ZIKGl2S3Yp4Vf7v6Oia4plG77kUb.jpg', '2026-12-08 04:27:11', '2026-12-08 04:27:11'),
(35, 4, 'People We Meet on Vacation', 'Emily Henry', '9780593441275', 'Hardcover', 384, 1195.00, 10, NULL, NULL, 0, 'Poppy and Alex seem to have nothing in common—she is a restless, free-spirited travel writer, while he is a reserved, routine-loving high school teacher. Yet ever since sharing a fateful car ride home from college years ago, the two have been inseparable best friends who reunite every summer for a weeklong vacation, no matter how far apart life takes them. That tradition ended abruptly two years ago after a trip went wrong, leaving them completely estranged. Desperate to recapture the happiness she felt before their falling-out, Poppy convinces Alex to take one final vacation together in Palm Springs, giving her just seven days to repair their broken friendship and face the unspoken feelings that have lingered between them all along.', 'products/cZpXG9D10PE1ANIVnMLVeH3r30hA4NjWLa47H5Wf.jpg', '2026-12-08 04:28:06', '2026-12-08 04:28:06'),
(36, 4, 'Red, White & Royal Blue', 'Casey McQuiston', '9781250316776', 'Paperback', 432, 599.00, 34, NULL, NULL, 0, 'When his mother became President of the United States, Alex Claremont-Diaz was promptly cast as the American equivalent of a young royal. Handsome, charismatic, genius—his image is pure millennial-marketing gold for the White House. There\'s only one problem: Alex has a beef with the actual prince, Henry, across the pond. And when the tabloids get hold of a photo involving an Alex-Henry altercation, U.S./British relations take a turn for the worse. Heads of family, state, and other handlers devise a plan for damage control: staging a truce between the two rivals. What at first begins as a fake, Instagrammable friendship grows deeper, and more dangerous, than either Alex or Henry could have imagined.', 'products/anXym9NJzJAYOnKtIXPqlXnJPrdbnUFAyXnRydjV.jpg', '2026-12-08 04:29:06', '2026-12-08 04:29:06'),
(37, 4, 'The Fault in Our Stars', 'John Green', '9780525478812', 'eBook', 313, 395.00, 10, NULL, NULL, 0, 'Despite the tumor-shrinking medical miracle that has bought her a few years, Hazel has never been anything but terminal, her final chapter inscribed upon diagnosis. But when a gorgeous plot twist named Augustus Waters suddenly appears at Cancer Kid Support Group, Hazel\'s story is about to be completely rewritten. Insightful, bold, irreverent, and raw, The Fault in Our Stars is an award-winning exploration of the funny, thrilling, and tragic business of being alive and in love.', 'products/WZOvj9kWXG3FBXMRxMIzBMvm6Iofv8x8YCJl5lDb.jpg', '2026-12-08 04:30:51', '2026-12-08 04:30:51'),
(38, 4, 'The Love Hypothesis', 'Ali Hazelwood', '9780593458150', 'Audiobook', NULL, 745.00, 10, NULL, NULL, 0, 'As a third-year Ph.D. candidate, Olive Smith doesn\'t believe in lasting romantic relationships—but her best friend does, and that\'s what got her into this situation. Convincing Anh that Olive is dating and well on her way to a happily ever after was always going to take more than hand-wavy Jedi mind tricks: scientists require proof. So, like any self-respecting biologist, Olive panics and kisses the first man she sees. That man is none other than Adam Carlsen, a young hotshot professor—and well-known ass. Which is why Olive is positively floored when Stanford\'s reigning lab tyrant agrees to keep her charade a secret and be her fake boyfriend. Suddenly their little experiment feels dangerously close to combustion, and Olive discovers that the only thing more complicated than a hypothesis on love is putting her own heart under the microscope.', 'products/w08YlWTlKu1Gac67xrUUnHvSx1dEq2aF16P8Gpow.jpg', '2026-12-08 04:31:46', '2026-12-08 04:31:46'),
(39, 4, 'The Spanish Love Deception', 'Elena Armas', '9781668002537', 'Hardcover', 487, 1250.00, 10, NULL, NULL, 0, 'Catalina Martín desperately needs a date to her sister\'s wedding. Especially since her little white lie about her American boyfriend has spiraled out of control. Now everyone she knows—including her ex and his fiancée—will be there and eager to meet him. She only has four weeks to find someone willing to cross the Atlantic and aid in her deception. Enter Aaron Blackford—her tall, handsome, condescending colleague—who surprisingly offers to step in. She\'d rather refuse; never has there been a more aggravating, blood-boiling, and insufferable man. But Catalina is desperate, and as the wedding draws nearer, Aaron looks like her best option. And she begins to realize he might not be as terrible in the real world as he is at the office.', 'products/ivkun3lYY6wsdKiSLuNxktd2eTRElBJWT9s6jgdn.jpg', '2026-12-08 04:32:31', '2026-12-08 04:32:31'),
(40, 4, 'To All the Boys I\'ve Loved Before', 'Jenny Han', '9781442426719', 'Paperback', 355, 5454.00, 76, NULL, NULL, 0, 'Lara Jean Song keeps her love letters in a hatbox her mother gave her. They aren\'t love letters that anyone else wrote for her; these are ones she\'s written. One for every boy she\'s ever loved—five in all. When she writes, she pours out her heart and soul and says all the things she would never say in real life, because her letters are for her eyes only. Until the day her secret letters are mailed, and suddenly, Lara Jean\'s love life goes from imaginary to out of control.', 'products/mVKrJfQGcKumY0JLgp4dNuttlKpweY8l3ZIXXbvR.jpg', '2026-12-08 04:33:14', '2026-12-08 04:33:14'),
(41, 5, 'Carrie', 'Stephen King', '9780385086950', 'eBook', 253, 349.00, 10, NULL, NULL, 0, 'Carrie White may be picked on by her classmates, but she has a gift. She can move things with her mind. Doors lock. Candles fall. This is her power and her problem. Then, an act of kindness, as spontaneous as the vicious taunts of her classmates, offers Carrie a chance to be a normal girl... until an unexpected cruelty turns her gift into a weapon of horror and destruction that no one will ever forget.', 'products/A23YBIUExJcWdK16iebxpGhrS6OI8rPiqY9Ty9VD.jpg', '2026-12-08 04:35:01', '2026-12-08 04:35:01'),
(42, 3, 'Coraline', 'Neil Gaiman', '9780060510480', 'Audiobook', NULL, 595.00, 10, NULL, NULL, 0, 'When Coraline steps through a locked door in her family\'s new flat, she discovers a parallel apartment eerily similar to her own—except everything seems much better. There, another mother and father with black button eyes welcome her with delicious food, exciting toys, and all the attention she could ever want. At first, this other world feels like a dream come true, until Coraline realizes her Other Mother has sinister plans to keep her there forever. Armed only with her wits, courage, and a talking black cat, Coraline must outsmart the creatures of the alternate world to rescue her real parents and escape back home.', 'products/kq9JGM4YBjciX8PFpGlpDX7tOfbWdYoHGrblvUbX.jpg', '2026-12-08 04:35:46', '2026-12-08 04:35:46'),
(43, 5, 'Gerald\'s Game', 'Stephen King', '9780670846504', 'Hardcover', 332, 1295.00, 56, NULL, NULL, 0, 'Jessie and Gerald Burlingame have gone to their isolated summer home on Lake Kashwakamak for a weekend getaway to spice up their marriage. When a bondage game takes a sudden, fatal turn, Jessie is left handcuffed to the bedposts with no one around for miles to hear her screams. Trapped in the remote cabin as night falls, she must battle thirst, exhaustion, the terrifying voices inside her own head, and a menacing presence lurking in the shadows if she hopes to survive.', 'products/HgUgiyJZ1XSW9WDrC6eA0WcgsV4lPyihDFKdY4CR.jpg', '2026-12-08 04:36:45', '2026-12-08 04:36:45'),
(44, 5, 'It', 'Stephen King', '9781501142970', 'Paperback', 1168, 795.00, 10, NULL, NULL, 0, 'Welcome to Derry, Maine. It’s a small city, a place as hauntingly familiar as your own hometown. Only in Derry the haunting is real. They were seven teenagers when they first stumbled upon the horror. Now they are grown-up men and women who have gone out into the big world to gain success and happiness. But the promise they made twenty-eight years ago calls them reunite in the same place where, as teenagers, they battled an evil creature that preyed on the city’s children. Now, children are being murdered again and their repressed memories of that terrifying summer return as they prepare to once again battle the monster lurking in Derry’s sewers.', 'products/BlXf5o7UcVUhtZ0uiJYH3YVd5qvNvVqJPdyxMnaB.jpg', '2026-12-08 04:37:20', '2026-12-08 04:37:20'),
(45, 5, 'Misery', 'Stephen King', '9781501143106', 'eBook', 368, 395.00, 10, NULL, NULL, 0, 'Paul Sheldon is a bestselling novelist who has finally met his biggest fan. Her name is Annie Wilkes, and she is more than a rabid reader—she is Paul\'s nurse, tending his shattered body after an automobile accident. But she is also his captor, keeping him prisoner in her isolated house. Now Annie wants Paul to write his greatest work—just for her. She has a lot of ways to spur him on. One is a needle. Another is an axe. And if they don\'t work, she can get really nasty.', 'products/TCCc838qNaRUHJktDDsZiOKevMEscLDGquX5i9DB.jpg', '2026-12-08 04:37:56', '2026-12-08 04:37:56'),
(46, 1, 'The Conjuring The Lover', 'David L. Johnson-McGoldrick, Rex Ogle', '9781779515087', 'eBook', 144, 850.00, 78, NULL, NULL, 0, 'Serving as a direct prelude to the horror film The Conjuring: The Devil Made Me Do It, this five-issue comic miniseries follows Jessica, a college freshman returning to campus after winter break who begins experiencing disturbing, supernatural phenomena. Feeling increasingly isolated and plagued by dark visions, she discovers she has become the target of an occultist who intends to use her in a sinister ritual. Alongside the main story, the volume features backup tales exploring the cursed artifacts locked away inside Ed and Lorraine Warren\'s infamous occult museum.', 'products/I7C2ga3ueWhlVujnhawGieteZ6QRVdVZJUW5edQE.jpg', '2026-12-08 04:38:40', '2026-12-08 04:38:40'),
(47, 5, 'The Exorcist', 'William Peter Blatty', '9780062094360', 'Hardcover', 400, 1150.00, 46, 'New arrival', NULL, 0, 'When eleven-year-old Regan MacNeil begins exhibiting erratic behavior and violent physical changes in her Georgetown home, her mother, actress Chris MacNeil, seeks answers from doctors and psychiatrists. As medical science fails to explain the terrifying transformation and unexplained phenomena escalating around the girl, Chris turns in desperation to Father Damien Karras, a local Jesuit priest wrestling with his own crisis of faith. Convinced that an ancient demonic entity has taken hold of Regan, Karras seeks the Church\'s permission to perform an exorcism alongside the experienced Father Lankester Merrin, setting off a harrowing battle for the young girl\'s soul.', 'products/6hTVFCrtOO2i2Ktl0BdduA7Qc0lBYxt4e2FldM6J.jpg', '2026-12-08 04:39:50', '2026-12-08 04:39:50'),
(48, 1, 'The Girl from the Well', 'Rin Chupeco', '9781492607113', 'Audiobook', NULL, 695.00, 10, NULL, NULL, 0, 'Okiku is a centuries-old vengeful spirit bound to wander the earth, freeing the trapped souls of murdered children and exacting lethal justice on their killers. Having long abandoned her own humanity, she expects her spectral existence to continue unchanged until she encounters Tark, a quiet teenager carrying a dark, parasitic entity within him. Recognizing that Tark is a victim rather than a perpetrator, Okiku joins forces with him and his eccentric cousin Callie to travel across the globe to Japan, racing to perform a dangerous exorcism before the malevolent force consumes him entirely.', 'products/TBWAVEM0slnF5sV1qgeeJGsp9KG1BF41KR6NzPcK.jpg', '2026-12-08 04:40:38', '2026-12-08 04:40:38'),
(49, 5, 'The Shining', 'Stephen King', '9780307743657', 'eBook', 447, 395.00, 10, NULL, NULL, 0, 'Recovering alcoholic and struggling writer Jack Torrance accepts a job as the winter caretaker of the isolated Overlook Hotel in the Colorado mountains, hoping the solitude will help him rebuild his career and repair his strained family life. Accompanied by his wife, Wendy, and their five-year-old son, Danny—who possesses psychic abilities known as \"the shining\"—Jack soon discovers the hotel has a violent and haunted history. As heavy snowstorms cut them off from the outside world, the malevolent forces within the Overlook prey on Jack\'s personal demons, turning their winter refuge into a deadly trap.', 'products/9u3nMQ03wFKPFGoxXNALwiToRbSYWqwCNojp8JwS.jpg', '2026-12-08 04:41:09', '2026-12-08 04:41:09'),
(50, 6, 'A Mind for Numbers', 'Barbara Oakley', '9780399165245', 'Paperback', 336, 845.00, 10, NULL, NULL, 0, 'Drawing on her own journey from struggling with math in school to becoming an engineering professor, Barbara Oakley offers practical, research-backed strategies for mastering technical and analytical subjects. The book explains how the brain switches between focused and diffuse modes of thinking, providing actionable techniques to overcome procrastination, avoid illusions of competence, and strengthen memory through active recall and chunking. Designed for students and lifelong learners alike, it demystifies the learning process and shows how anyone can build confidence and proficiency in math and science.', 'products/rIaTG49TRroTJTTlDi4nJ1ReFktsyjZVPn3cQCGs.jpg', '2026-12-08 04:42:00', '2026-12-08 04:42:00'),
(51, 7, 'Atomic Habits', 'James Clear', '9780735211292', 'Paperback', 320, 1350.00, 67, NULL, NULL, 0, 'James Clear presents a practical framework for improving every day through small, incremental changes rather than relying on willpower or massive overhauls. Drawing on insights from biology, psychology, and neuroscience, the book introduces a four-step model of behavior change—cue, craving, response, and reward—alongside actionable strategies for designing your environment, stacking new routines onto existing ones, and shifting your underlying identity so good habits become automatic and bad ones fade away.', 'products/TbU11ACOXnkhWJX7feQev6NrcqhC5K9YNP79iz5d.jpg', '2026-12-08 04:42:51', '2026-12-08 04:42:51'),
(52, 7, 'Deep Work', 'Cal Newport', '9781455586691', 'Audiobook', NULL, 745.00, 10, NULL, NULL, 0, 'Computer science professor Cal Newport argues that the ability to focus without distraction on cognitively demanding tasks is becoming both increasingly rare and increasingly valuable in the modern economy. Through real-world stories and actionable strategies, the book outlines a four-rule framework for cultivating intense concentration—including scheduling uninterrupted blocks of work, embracing boredom, quitting distracting social media tools, and eliminating shallow tasks—to help professionals produce higher-quality output in less time.', 'products/nWgnyklus0LlH1YBPVDxdPkyd50GWFaBOjgW9tdR.jpg', '2026-12-08 04:43:25', '2026-12-08 04:43:25'),
(53, 7, 'How to Read a Book', 'Mortimer J. Adler, Charles Van Doren', '9780671212094', 'eBook', 426, 495.00, 10, NULL, NULL, 0, 'Originally published in 1940 and extensively revised in 1972, this classic manual breaks down reading from a passive pastime into an active, disciplined skill. Mortimer J. Adler and Charles Van Doren outline four progressive levels of reading—elementary, inspectional, analytical, and syntopical—providing practical rules for skimming, questioning an author\'s arguments, and synthesizing ideas across multiple works. The book also offers tailored approaches for reading different genres, ranging from history and science to philosophy, poetry, and imaginative literature.', 'products/bKas4bGvHfHz16WUOMCSL5lj4YcX1BiLyxz8yd8t.jpg', '2026-12-08 04:44:00', '2026-12-08 04:44:00'),
(54, 6, 'Learning How to Learn', 'Barbara Oakley, Terrence Sejnowski, Alistair McConville', '9780143132547', 'Paperback', 256, 595.00, 10, NULL, NULL, 0, 'Adapted from the popular online course and tailored for younger readers, this illustrated guide translates neuroscience and cognitive psychology into practical study habits. Barbara Oakley and Terrence Sejnowski explain how the brain builds neural pathways, alternates between focused and diffuse thinking modes, and stores information in long-term memory. Through relatable metaphors, visual diagrams, and actionable tips, the book helps students overcome procrastination, sharpen concentration, and build effective learning routines without burning out.', 'products/CaBXhbzruOl6fhLKKBVA0P85UydQFUS8QzjWx3sb.jpg', '2026-12-08 04:45:02', '2026-12-08 04:45:02'),
(55, 7, 'Make it Stick the Science of Successful Learning', 'Peter C. Brown, Henry L. Roediger III, Mark A. McDaniel', '9780674729018', 'Hardcover', 336, 1295.00, 10, NULL, NULL, 0, 'Drawing on empirical research in cognitive psychology, this guide challenges traditional study habits like rereading and massed practice, demonstrating that effortful learning yields far stronger long-term retention. Through real-world stories of pilots, surgeons, and athletes, the authors illustrate how techniques such as active retrieval, spaced repetition, and interleaving different problem types strengthen neural connections and build durable mastery. Designed for students, educators, and lifelong learners, the book provides actionable strategies to overcome the illusion of familiarity and turn temporary recall into lasting knowledge.', 'products/Ez9vSXOxA0u9yE6s2jWRK0cQNDrwHLkDJoY5Fth3.jpg', '2026-12-08 04:45:46', '2026-12-08 04:45:46'),
(56, 7, 'The 7 Habits of Highly Effective Teens', 'Sean Covey', '9781476764665', 'Audiobook', NULL, 745.00, 10, NULL, NULL, 0, 'Adapting Stephen R. Covey’s classic framework specifically for adolescents, Sean Covey provides an entertaining, practical roadmap for navigating high school, friendships, family dynamics, and future goals. Filled with relatable stories, cartoons, and real quotes from teens around the world, the book breaks down seven foundational principles—from taking responsibility for one\'s choices and setting clear priorities to building healthy relationships and maintaining personal balance—empowering young readers to boost their self-esteem and take control of their lives.', 'products/yKW71y3n2kk56bQbFwsMSOdHIL7InaUOn5vXv3NB.jpg', '2026-12-08 04:46:28', '2026-12-08 04:46:28'),
(57, 7, 'The Only Study Guide You\'ll Ever Need', 'Jade Bowler', '9781788704151', 'eBook', 288, 445.00, 56, NULL, NULL, 0, 'Drawing on her own academic experiences and insights from cognitive science, student content creator Jade Bowler shares an encouraging, practical handbook for mastering schoolwork without burning out. The guide covers evidence-based revision techniques—such as active recall, spaced repetition, and effective note-taking—alongside strategies for time management, overcoming procrastination, and managing exam stress. Written in a relatable, peer-to-peer tone, it helps students build sustainable study routines and confidence in their ability to learn.', 'products/qOuw5ZEx3wGZyYNklDVar6Nt8Mm705vTMF6snaVe.jpg', '2026-12-08 04:47:07', '2026-12-08 04:47:07'),
(58, 7, 'The Organized Student', 'Donna Goldberg, Jennifer Zwiebel', '9780743270205', 'Paperback', 240, 795.00, 39, NULL, NULL, 0, 'Professional organizer Donna Goldberg addresses one of the most common obstacles to academic success: disorganization. Designed for parents and educators of children from elementary school through high school, this practical guide identifies different organizational styles and provides tailored, step-by-step systems for managing backpacks, study spaces, homework routines, and digital clutter. By focusing on age-appropriate habits and executive functioning skills, the book equips adults to help students build lasting independence, reduce daily school stress, and stay on top of long-term projects.', 'products/MjY4T5cpa7NMVfoFBXq5L7ijkeEN5sZtTd13plS4.jpg', '2026-12-08 04:47:49', '2026-12-08 04:47:49'),
(59, 7, 'The Study Handbook', 'Heron Books', '9780897391634', 'Hardcover', 275, 1450.00, 10, NULL, NULL, 0, 'Designed for teens, young adults, teachers, and parents, this practical manual outlines core principles of learning alongside step-by-step techniques for identifying and resolving study roadblocks. Through clear explanations and structured guidance, it addresses common barriers to comprehension—such as misunderstood vocabulary, lack of practical application, and steep learning gradients—equipping students with actionable tools to study independently and retain new material with confidence.', 'products/agYjBno0cOZX9yMJD6oVdBTqYzcTqU1f6HyRrLQv.jpg', '2026-12-08 04:48:39', '2026-12-08 04:48:39'),
(60, 5, 'The Adventures of Sherlock Holmes', 'Arthur Conan Doyle', '9781441713421', 'Audiobook', NULL, 695.00, 10, NULL, NULL, 0, 'Originally published in 1892, this landmark collection brings together twelve classic short stories narrated by Dr. John Watson, chronicling the brilliant deductive feats of London’s foremost consulting detective, Sherlock Holmes. From outwitting the formidable Irene Adler in \"A Scandal in Bohemia\" to unraveling the strange mysteries of \"The Red-Headed League,\" \"The Speckled Band,\" and \"The Blue Carbuncle,\" each case showcases Holmes’s sharp observation, forensic reasoning, and knack for uncovering hidden truths beneath Victorian society\'s surface.', 'products/EaLRw9TugwKYSZyxcbxg8Y3IDBx6WVvJ93jvQIxm.jpg', '2026-12-08 04:49:29', '2026-12-08 04:49:29'),
(61, 1, 'Frankenstein', 'Mary Shelley', '9780486282114', 'eBook', 280, 345.00, 10, NULL, NULL, 0, 'Obsessed with uncovering the secret of imparting life to inanimate matter, ambitious young scientist Victor Frankenstein succeeds in assembling and animating a sentient creature—only to recoil in horror at its grotesque appearance. Abandoned and shunned by society, the intelligent yet deeply lonely Creature seeks revenge against his creator, sparking a tragic pursuit across Europe and into the Arctic wastes that explores themes of scientific hubris, moral responsibility, and what it truly means to be human.', 'products/dq8wtnhcjh9DvFuY83o3bdgOHUNlTRLfMQDfpqN4.jpg', '2026-12-08 04:50:08', '2026-12-08 04:50:08'),
(62, 5, 'Good Girl\'s Guide to Murder', 'Holly Jackson', '9781984896391', 'Paperback', 400, 645.00, 10, NULL, NULL, 0, 'Five years after high school senior Andie Bell was murdered by her boyfriend Sal Singh, who subsequently took his own life, the quiet English town of Little Kilton still treats the case as closed. However, seventeen-year-old Pippa Fitz-Amobi decides to re-examine the tragedy for her senior capstone project, convinced that Sal was innocent and the real killer remains free. As Pip uncovers hidden secrets, dark lies, and conflicting alibis with the help of Sal\'s younger brother Ravi, someone in town will go to dangerous lengths to keep the truth buried.', 'products/UEIF844GEKb8HV1tGEB5Gt9syMQ6vArwxe8EB54S.jpg', '2026-12-08 04:50:48', '2026-12-08 04:51:23'),
(63, 1, 'Good Wives', 'Louisa May Alcott', '9780141321097', 'Hardcover', 320, 1195.00, 50, NULL, NULL, 0, 'Continuing the story of the March sisters three years after Little Women, this classic follow-up follows Meg, Jo, Beth, and Amy as they step into young adulthood and navigate marriage, career ambitions, and personal loss. While Meg adjusts to the realities of domestic life and motherhood, Jo moves to New York to pursue her literary dreams, Amy travels across Europe refining her artistic talent, and Beth faces fragile health—testing the enduring bond that holds the family together through every triumph and heartbreak.', 'products/nwwtBhHIcPUumG5ae6zafTXmNUefbynCbMWdphLw.jpg', '2026-12-08 04:53:15', '2026-12-08 04:53:15'),
(64, 5, 'If We Were Villains', 'M. L. Rio', '9781250095299', 'Audiobook', NULL, 845.00, 10, NULL, NULL, 0, 'Oliver Marks has just served ten years in prison for a murder he may or may not have committed, and on the day of his release, the detective who put him away asks to finally hear the truth. Looking back on his fourth year at an elite arts conservatory, Oliver recounts the intense friendships, fierce rivalries, and theatrical obsessions of seven Shakespearean acting students whose onstage personas begin to bleed dangerously into real life—culminating in a tragic death that forces them to deliver the most convincing performance of their lives.', 'products/i1ASlzc7RdJRuHAcfJF3qC7xpK8GdeEqcJL4wvmQ.jpg', '2026-12-08 04:54:01', '2026-12-08 04:54:01'),
(65, 1, 'Little Women', 'Louisa May Alcott', '9780147514011', 'eBook', 449, 395.00, 10, NULL, NULL, 0, 'Set in New England during the American Civil War, this beloved classic follows the lives, struggles, and dreams of the four March sisters—romantic Meg, spirited Jo, gentle Beth, and artistic Amy—as they grow from childhood into young women. With their father away serving as a chaplain, the girls rely on the steady guidance of their mother, Marmee, and their close friendship with their wealthy neighbor Laurie to navigate poverty, personal flaws, family illness, and the pursuit of love and independence.', 'products/PNwx6opGJ0jK2TO90k6VCiH6NhFFBWVA01soozja.jpg', '2026-12-08 04:54:40', '2026-12-08 04:54:40'),
(66, 4, 'Pride and Prejudice', 'Jane Austen', '9780141439518', 'Paperback', 432, 545.00, 10, NULL, NULL, 0, 'Set in Regency-era rural England, Jane Austen’s beloved novel follows the sharp-witted Elizabeth Bennet as she navigates societal expectations, family pressure, and questions of marriage, morality, and class. When the wealthy, aloof Mr. Fitzwilliam Darcy arrives in the neighborhood alongside his amiable friend Mr. Bingley, initial misunderstandings and mutual pride spark a tense dynamic between Elizabeth and Darcy—forcing both to confront their own prejudices and misjudgments before recognizing their true feelings for one another.', 'products/vM4NJwozGfoYuXDSPT6GBvZxcHmmIK2F9cqx3XzY.jpg', '2026-12-08 04:55:24', '2026-12-08 04:55:41'),
(67, 1, 'The Both Die at the End', 'Adam Silvera', '9780062457790', 'Hardcover', 384, 1195.00, 88, NULL, NULL, 0, 'On September 5, shortly after midnight, Death-Cast calls Mateo Torrez and Rufus Emeterio to deliver the devastating news that they are going to die today. Complete strangers from different walks of life, the two teens connect through the Last Friend app, determined to spend their final hours together. Over the course of a single unforgettable day, Mateo and Rufus embark on one last great adventure, learning to confront their fears, let go of regrets, and truly live before their time runs out.', 'products/3k5fCZ59QydJLfeNGMxeUETlRoI4iVUGSeeZNcic.jpg', '2026-12-08 04:56:34', '2026-12-08 04:56:34'),
(68, 3, 'The Curious Incident of The Dog in the Night-Time', 'Mark Haddon', '9781400032716', 'Audiobook', NULL, 745.00, 10, NULL, NULL, 0, 'Fifteen-year-old Christopher John Francis Boone possesses an extraordinary mind for mathematics and logic, though he struggles with everyday social interactions and sensory overload. When he discovers his neighbor\'s poodle, Wellington, killed with a garden fork just after midnight, Christopher decides to channel his favorite detective, Sherlock Holmes, and investigate the crime. As he records his findings in a book, his detective work uncovers deeply guarded family secrets that upend his carefully ordered world and force him onto a daunting journey alone.', 'products/ndScVzDVwcLnMIHEYShwZ0I0CJlJWvoJYgQRzutD.jpg', '2026-12-08 04:57:26', '2026-12-08 04:57:26'),
(69, 1, 'The Picture of Dorian Gray', 'Oscar Wilde', '9780141439570', 'eBook', 254, 345.00, 10, NULL, NULL, 0, 'Captivated by his own extraordinary beauty and swayed by the hedonistic philosophy of the cynical Lord Henry Wotton, young Dorian Gray makes a fateful wish: that a newly painted portrait of him would bear the marks of age and sin while he remains forever youthful. As Dorian plunges into a life of vanity, moral corruption, and secret cruelty in Victorian London, his physical appearance stays untouched—while the hidden canvas steadily warps into a monstrous reflection of his decaying soul.', 'products/iOnXLoUbmJBiP4DZiLry5gmnwMUi5D6HJAUafJub.jpg', '2026-12-08 04:58:26', '2026-12-08 04:58:26'),
(70, 4, 'Peculiar Stars', 'Rebecca Yarros', '9781728296227', 'Paperback', 416, 750.00, 10, NULL, NULL, 0, 'A sweeping, emotional story of love, second chances, and finding your way home when life takes an unexpected turn. From #1 New York Times bestselling author Rebecca Yarros comes an unforgettable contemporary romance about two people drawn together under the most unlikely circumstances, discovering that sometimes the brightest light is found in the darkest sky.', 'products/t6GaO8gHxYwodspNO4rFSpUkmL9otAduoiYsaiLE.png', '2026-12-09 19:19:48', '2026-12-09 19:19:48'),
(71, 3, 'The Silversmith (The Selvaren Book One)The Silversmith (The Selvaren Book One)', 'LJ Claren', '9781035077991', 'Paperback', 448, 750.00, 10, NULL, NULL, 0, 'In a realm bound by ancient magic and dangerous secrets, a skilled silversmith holds the power to forge weapons—and fates—like no other. Drawn into a deadly web of court intrigue and forbidden attraction, she must decide whom to trust when every alliance comes with a price. The first captivating installment in The Selvaren series, blending slow-burn romance, intricate world-building, and high-stakes fantasy.', 'products/UYzhW1NkNT4HESxxaLKL3CrmwLXEXG95UUZTUH2d.png', '2026-12-09 19:20:59', '2026-12-09 19:20:59'),
(72, 1, 'The Song of Achilles', 'Madeline Miller', '9780062060617', 'eBook', 416, 390.00, 10, NULL, NULL, 0, 'Greece in the age of heroes. Patroclus, an awkward young prince, has been exiled to the court of King Peleus and his perfect son Achilles. Despite their differences, Achilles befriends the shamed prince, and as they grow into young men skilled in the arts of war and medicine, their bond blossoms into something deeper—despite the displeasure of Achilles\'s mother Thetis, a cruel sea goddess. When word comes that Helen of Sparta has been kidnapped, Achilles is called to Troy to fulfill his destiny, and Patroclus follows, torn between love and fear for his friend.', 'products/wX6Iq4SlO60qLBO13OgO7tbxcPjmOkhUMOe2tsCd.png', '2026-12-09 19:23:06', '2026-12-09 19:23:06'),
(73, 4, 'Shadow Girl', 'Liana Liu', '9781338818215', 'Paperback', 368, 680.00, 10, NULL, NULL, 0, 'Sixteen-year-old Mei Li is the invisible girl—always in the shadows of her overachieving older sister, always keeping her head down at school, and always hiding her true self behind the screen of her popular online art account. When a chance encounter brings her closer to the boy everyone notices, Mei has to decide whether to keep playing it safe in the background or finally step into the spotlight and claim her own story.', 'products/QzbCyma9WuNPp9gvVs4wjHdv8FiozmAs6olXNWUG.png', '2026-12-09 19:26:53', '2026-12-09 19:26:53'),
(74, 9, '1999 Exhibition: Memories of That Day That Never Existed (1999展 —存在しないあの日の記憶—)', 'Yoneyama Mai (米山舞)', '9784046848215', 'Hardcover', 128, 1450.00, 56, NULL, NULL, 0, '\"You want to see the end of the world, don\'t you?\" An official artbook and exhibition catalog by acclaimed Japanese illustrator Yoneyama Mai, capturing the haunting, nostalgic, and apocalyptic atmosphere of 1999 Exhibition: Memories of That Day That Never Existed at the Roppongi Museum. Featuring torn-paper motifs, glitch aesthetics, and evocative character artwork exploring the turn-of-the-millennium dread and beauty of a day that never came to pass.', 'products/jBhUzLUXunXyJOTCoP5H8R13bB1i4zGdoo5C6E0I.png', '2026-12-09 19:28:11', '2026-12-09 19:28:11'),
(75, 4, 'Loving Lost Things', 'Nome Autore', '9798865412908', 'eBook', 310, 299.00, 10, NULL, NULL, 0, 'Some things are meant to be forgotten, while others leave a mark that never fades. Haunted by the choices of her past and the pieces of herself she left behind, she sets out to rebuild a life from the wreckage—only to cross paths with someone who refuses to let her keep her heart locked away. An emotional, poignant story of grief, forgiveness, and learning how to love again when you feel broken beyond repair.', 'products/JYyEnYSFyUwLEjOTkKoBCLB8hvhlzxOy6h7kUxue.png', '2026-12-09 19:29:40', '2026-12-09 19:29:40'),
(76, 5, 'The Silent Patient', 'Alex Michaelides', '9781250301703', 'Paperback', 368, 999.00, 46, NULL, NULL, 0, 'Alicia Berenson’s life is seemingly perfect. A famous painter married to an in-demand fashion photographer, she lives in a grand house with big windows overlooking a park in one of London’s most desirable areas. One evening her husband Gabriel returns home late from a fashion shoot, and Alicia shoots him five times in the face, and then never speaks another word. Theo Faber is a criminal psychotherapist who has waited a long time for the opportunity to work with Alicia, and his determination to get her to talk and unravel the mystery takes him down a twisting path into his own motivations.', 'products/hs9ZUKoiGGgSfyBoliRd6tHA1NRtdWewgT8i7qhl.png', '2026-12-09 19:30:55', '2026-12-09 19:30:55'),
(77, 6, 'Project Hail Mary', 'Andy Weir', '9780593135204', 'Hardcover', 496, 1450.00, 83, NULL, NULL, 0, 'Ryland Grace is the sole survivor on a desperate, last-chance mission—and if he fails, humanity and the earth itself will perish. Except that right now, he doesn\'t know that. He can\'t even remember his own name, let alone the nature of his assignment or how to complete it. All he knows is that he\'s been asleep for a very, very long time, and he\'s just been awakened to find himself millions of miles from home, with nothing but two corpses for company.', 'products/kYbunB5nsi04B2YsUj7KBCJDNalxvJjXlCPev6VN.png', '2026-12-09 19:32:20', '2026-12-09 19:32:20'),
(78, 8, 'Percy Jackson & the Olympians: The Lightning Thief', 'Rick Riordan', '9780786838653', 'Paperback', 416, 599.00, 35, NULL, NULL, 0, 'Twelve-year-old Percy Jackson is on the most dangerous quest of his life. With the help of a satyr and a daughter of Athena, Percy must journey across the United States to catch a thief who has stolen the original weapon of mass destruction—Zeus’s master lightning bolt. Along the way, he must face a host of mythological enemies determined to stop him, and most of all, he must come to terms with a father he has never known, and an Oracle that has warned him of betrayal by a friend.', 'products/vdtk3BEAIyzCLLXWWtfoorzu6qcsRUZ1SwR6IUkE.png', '2026-12-09 19:34:36', '2026-12-09 19:34:36'),
(79, 1, 'The Midnight Library', 'Matt Haig', '9780525559474', 'eBook', 304, 380.00, 27, NULL, NULL, 0, 'Between life and death there is a library, and within that library, the shelves go on forever. Every book provides a chance to try another life you could have lived. To see how things would be if you had made other choices... Would you have done anything different, if you had the chance to undo your regrets? A dazzling novel about all the choices that go into a life well lived, from the internationally bestselling author of Reasons to Stay Alive and How To Stop Time.', 'products/0OGmgxJQKpTdz12Rt2wtawMYRM3A8APJj7gMbiJA.png', '2026-12-09 19:35:36', '2026-12-09 19:35:36'),
(80, 3, 'Fourth Wing', 'Rebecca Yarros', '9781649374042', 'Hardcover', 528, 1499.00, 19, NULL, NULL, 0, 'Twenty-year-old Violet Sorrengail was supposed to enter the Scribe Quadrant, living a quiet life among books and history. Now, the commanding general—also known as her tough-as-talons mother—has ordered Violet to join the hundreds of candidates striving to become the elite of Navarre: dragon riders. In a brutal war college where dragons don\'t bond to \"fragile\" humans and fewer cadets survive than graduate, Violet will need every edge of her wits just to see the next sunrise.', 'products/YWhpOt82DffMKi4jEAuxDSRDFPcj9ewleqkPFaGc.png', '2026-12-09 19:36:39', '2026-12-09 19:36:39'),
(81, 4, 'The Love Hypothesis', 'Ali Hazelwood', '9780593336823', 'Paperback', 384, 699.00, 26, NULL, NULL, 0, 'As a third-year Ph.D. candidate, Olive Smith doesn\'t believe in lasting romantic relationships—but her best friend does, and that\'s what got her into this situation. Convincing Anh that Olive is dating and well on her way to a happily ever after takes more than hand-wavy Jedi mind tricks: scientists require proof. So, like any self-respecting biologist, Olive panics and kisses the first man she sees—who turns out to be Adam Carlsen, a young hotshot professor and well-known ass.', 'products/aRlcoqE1KtVNBErtMef8BpME89nNEpxwrtsXPuba.png', '2026-12-09 19:37:35', '2026-12-09 19:37:35'),
(82, 1, 'The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', '9781501161933', 'Paperback', 400, 749.00, 78, NULL, NULL, 0, 'Aging and reclusive Hollywood movie icon Evelyn Hugo is finally ready to tell the truth about her glamorous and scandalous life. When she chooses unknown magazine reporter Monique Grant for the job, no one is more astounded than Monique herself—leading to an unforgettable story of ruthless ambition, unexpected friendship, and a great forbidden love.', 'products/BuvfKun9ExYl0xGMy6NK7YWbOYrze3zlM4y0OpnW.png', '2026-12-09 19:38:40', '2026-12-09 19:38:40'),
(83, 5, 'The Housemaid', 'Freida McFadden', '9781538742570', 'eBook', 336, 320.00, 79, NULL, NULL, 0, 'Desperate for a fresh start, Millie takes a live-in housekeeping job for the wealthy Winchester family, complete with a tiny attic bedroom that locks from the outside. As Nina Winchester\'s erratic behavior escalates and dark secrets surface behind closed doors, Millie realizes that the Winchesters\' dangerous truths pale in comparison to her own.', 'products/WjsxSkL3NOtydErI4Rf1tSfBXq0E4istYsS1Pq2U.png', '2026-12-09 19:39:25', '2026-12-09 19:39:25'),
(84, 2, 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', '9780062316097', 'Hardcover', 464, 1350.00, 10, NULL, NULL, 0, 'Spanning from the Stone Age to the twenty-first century, this sweeping history traces how Homo sapiens evolved from an insignificant ape to the dominant force shaping Earth\'s ecosystems, societies, and economies. Blending biology, anthropology, and history, Yuval Noah Harari examines how shared myths, money, empires, and science united humanity—and questions what our future holds.', 'products/eDuCVQtxDI7KzLPYigDXaTo176IrzdncNz3kcQ4f.png', '2026-12-09 19:40:00', '2026-12-09 19:40:00');
INSERT INTO `products` (`id`, `category_id`, `name`, `author`, `isbn`, `format`, `pages`, `price`, `stock`, `badge`, `rating`, `reviews_count`, `description`, `image`, `created_at`, `updated_at`) VALUES
(85, 8, 'Matilda', 'Roald Dahl', '9780142410370', 'Paperback', 240, 495.00, 76, NULL, NULL, 0, 'Matilda Wormwood is an extraordinary young genius stuck with cruel, television-obsessed parents who treat her like a nuisance and a tyrannical headmistress, Miss Trunchbull, who terrorizes Crunchem Hall Primary School. Armed with a razor-sharp mind, a love of reading, and a newly discovered telekinetic gift, Matilda sets out to protect her kindhearted teacher Miss Honey and turn the tables on the bullies.', 'products/pNnV6cMOxqfYRMiI2Nc2opss16GST9sdcOYOeggw.png', '2026-12-09 19:40:43', '2026-12-09 19:40:43'),
(86, 9, 'Spy x Family, Vol. 1', 'Tatsuya Endo', '9781974715466', 'Paperback', 216, 599.00, 92, NULL, NULL, 0, 'Master spy Twilight must infiltrate an elite private school to prevent a war between rival nations—which means he needs a fake family within a week. Unbeknownst to him, the sweet orphan girl he adopts is a telepath, and the gentle woman who agrees to be his wife is a lethal underground assassin, creating a makeshift household full of hilarious high-stakes secrets.', 'products/2DpFa48kG183UTY4PDyKUbYjoCPd3LO2c5GPWCXG.png', '2026-12-09 19:41:54', '2026-12-09 19:41:54'),
(87, 3, 'Dune', 'Frank Herbert', '9780441172719', 'Paperback', 896, 799.00, 46, NULL, NULL, 0, 'Set on the desert planet Arrakis, Dune is the story of the boy Paul Atreides, heir to a noble family tasked with ruling an inhospitable world where the only thing of value is the \"spice\" melange, a drug capable of extending life and enhancing consciousness. Coveted across the known universe, melange is a prize worth killing for—and when House Atreides is betrayed, the destruction of Paul\'s family sets the boy on a journey toward a destiny greater than he could ever have imagined.', 'products/9cpiENGLL39Lr7g7Xfilfw7BncRQICqzXAqo7V4a.png', '2026-12-09 19:42:51', '2026-12-09 19:42:51'),
(88, 7, 'The Psychology of Money: Timeless Lessons on Wealth, Greed, and Happiness', 'Morgan Housel', '9780857197689', 'Hardcover', 256, 1150.00, 43, NULL, NULL, 0, 'Doing well with money isn\'t necessarily about what you know—it\'s about how you behave. In nineteen short stories, award-winning author Morgan Housel explores the strange ways people think about money and teaches you how to make better sense of one of life\'s most important topics.', 'products/JSaeKyyKJtCOJNVANlBS7RW4ZvFAsSpm6q2JyDR5.png', '2026-12-09 19:43:53', '2026-12-09 19:43:53'),
(89, 9, 'Jujutsu Kaisen, Vol. 1', 'Gege Akutami', '9781974710027', 'eBook', 192, 350.00, 57, NULL, NULL, 0, 'Although Yuji Itadori looks like your average teenager, his immense physical strength is something to behold! Every sports club wants him to join, but Itadori would rather hang out with the school outcasts in the Occult Research Club. One day, the club manages to get their hands on a sealed cursed object—and little do they know the terror they\'ll unleash when they break the seal.', 'products/LpB62ht6XSd1Gqaj2gx33cIb8wqZr8uWkOvy47Ms.png', '2026-12-09 19:44:33', '2026-12-09 19:44:33'),
(90, 5, 'Gone Girl', 'Gillian Flynn', '9780307588371', 'Paperback', 432, 680.00, 10, 'New arrival', NULL, 0, 'On a warm summer morning in North Carthage, Missouri, it is Nick and Amy Dunne\'s fifth wedding anniversary. Presents are being wrapped and reservations are being made when Nick\'s clever and beautiful wife disappears. Under pressure from the police and a growing media frenzy, Nick\'s portrait of a blissful union begins to crumble, leaving everyone asking the same question: Did Nick Dunne kill his wife?', 'products/5kCrJNwVZGqZi4kgz2QgTIOAoejJN2UUNeXVCC8i.png', '2026-12-09 19:45:39', '2026-12-09 19:45:39'),
(91, 8, 'Charlotte\'s Web', 'E.B. White', '9780061124952', 'Hardcover', 192, 850.00, 12, NULL, NULL, 0, 'Some Pig. Humble. Radiant. These are the words in Charlotte\'s Web, high up in Zuckerman\'s barn. Charlotte\'s spiderweb tells of her feelings for a little pig named Wilbur, who simply wants a friend, and also expresses the love of a girl named Fern, who saved Wilbur\'s life when he was born the runt of his litter.', 'products/ANA0YaSKJDRHvSHdKzuhHIwmTsml0uAofKzGkzTO.png', '2026-12-09 19:46:20', '2026-12-09 19:46:20'),
(92, 4, 'Beach Read', 'Emily Henry', '9781984806734', 'Paperback', 384, 699.00, 10, NULL, NULL, 0, 'Augustus Everett is an acclaimed author of literary fiction. January Andrews writes bestselling romance. When she pens a happily ever after, he kills off his entire cast. They\'re polar opposites—until they wind up in neighboring beach houses, broke and bogged down with writer\'s block. One hazy evening, they strike a deal designed to get them out of their creative ruts: Augustus will spend the summer writing something happy, and January will pen the next Great American Novel.', 'products/wAfdd0oU7PMcSHcONoz0u4VveJRNC5zwq1dDm4Zf.png', '2026-12-09 19:47:20', '2026-12-09 19:47:20'),
(93, 5, 'The Da Vinci Code', 'Dan Brown', '9780385504201', 'eBook', 489, 395.00, 42, NULL, NULL, 0, 'While in Paris, Harvard symbologist Robert Langdon is awakened by a phone call in the dead of the night. The elderly curator of the Louvre has been murdered inside the museum, his body covered in baffling symbols. As Langdon and gifted French cryptologist Sophie Neveu sort through the bizarre riddles, they are stunned to discover a trail of clues hidden in the works of Leonardo da Vinci—clues visible for all to see and yet ingeniously disguised by the painter.', 'products/uYklTGq6486FLt79fS0KlXBDxAGl8hvDEYW3yfDO.png', '2026-12-09 19:48:08', '2026-12-09 19:48:08'),
(94, 6, 'A Brief History of Time: From the Big Bang to Black Holes', 'Stephen Hawking', '9780553380163', 'Hardcover', 256, 1199.00, 10, NULL, NULL, 0, 'A landmark volume in science writing by one of the great minds of our time, Stephen Hawking\'s book explores such profound questions as: How did the universe begin—and what made its start possible? Does time always flow forward? Is the universe unending—or are there boundaries? Written in clear, accessible language for non-specialists, it brings readers to the very edges of space, time, and black holes.', 'products/pnX7JmQibCTI3No6spOGOrPteZM558Lg3Vrfakgc.png', '2026-12-09 19:48:44', '2026-12-09 19:48:44'),
(95, 7, 'he Subtle Art of Not Giving a F*ck: A Counterintuitive Approach to Living a Good Life', 'Mark Manson', '9780062457714', 'eBook', 224, 350.00, 86, NULL, NULL, 0, 'In this generation-defining self-help guide, a superstar blogger cuts through the crap to show us how to stop trying to be \"positive\" all the time so that we can truly become better, happier people. Backed by both academic research and well-timed poop jokes, Mark Manson argues that improving our lives hinges not on our ability to turn lemons into lemonade, but on learning to stomach lemons better.', 'products/eZmSrnqCslYUJR9exYjCAl2LceMY9SDf2cDsXWaM.png', '2026-12-09 19:49:25', '2026-12-09 19:49:25'),
(96, 3, 'The Hobbit, or There and Back Again', 'J.R.R. Tolkien', '9780547928227', 'Paperback', 310, 650.00, 50, NULL, NULL, 0, 'Bilbo Baggins is a hobbit who enjoys a comfortable, unambitious life, rarely traveling any farther than his pantry or cellar. But his contentment is disturbed when the wizard Gandalf and a company of dwarves arrive on his doorstep one day to whisk him away on an adventure. They have launched a plot to raid the treasure hoard guarded by Smaug the Magnificent, a large and very dangerous dragon.', 'products/dOySrIBu0cO6KrZr1Iw3qhZ9dC318Q2lmcdxpi6V.png', '2026-12-09 19:50:22', '2026-12-09 19:50:22'),
(97, 2, 'Educated: A Memoir', 'Tara Westover', '9780399590504', 'Hardcover', 352, 1299.00, 10, NULL, NULL, 0, 'Born to survivalists in the mountains of Idaho, Tara Westover was seventeen the first time she set foot in a classroom. Her family was so isolated from mainstream society that there was no one to ensure the children received an education, and no one to intervene when one of Tara\'s older brothers became violent. Her quest for knowledge transformed her, taking her over oceans and across continents, to Harvard and to Cambridge University.', 'products/cp4bWCfoLoAGQOb8wBJfQDBnPx9U0qXDa6jUFjEH.png', '2026-12-09 19:50:55', '2026-12-09 19:50:55'),
(98, 9, 'Demon Slayer: Kimetsu no Yaiba, Vol. 1', 'Koyoharu Gotouge', '9781974700523', 'eBook', 192, 350.00, 51, NULL, NULL, 0, 'Learning to destroy demons won\'t be easy, and Tanjiro barely knows where to start. The surprise appearance of another boy named Giyu, who seems to know what\'s going on, might provide some answers—but only if Tanjiro can stop Giyu from killing his sister first!', 'products/g8P2DTPizBOaTZhGwagnzOf7a6QVivauT9BiY0aG.png', '2026-12-09 19:51:38', '2026-12-09 19:51:38'),
(99, 1, 'The Alchemist', 'Paulo Coelho', '9780062315007', 'eBook', 208, 595.00, 28, NULL, NULL, 0, 'Combining magic, mysticism, wisdom, and wonder into an inspiring tale of self-discovery, The Alchemist has become a modern classic. Paulo Coelho\'s masterpiece tells the mystical story of Santiago, an Andalusian shepherd boy who yearns to travel in search of a worldly treasure. His quest will lead him to riches far different—and far more satisfying—than he ever imagined.', 'products/SdlGSTKeeTLrvOR0m3pbmXnT5qKSFs5tnjmFSMhW.png', '2026-12-09 19:52:15', '2026-12-09 19:52:15'),
(100, 5, 'Verity', 'Colleen Hoover', '9781538724736', 'eBook', 336, 360.00, 47, NULL, NULL, 0, 'Lowen Ashleigh is a struggling writer on the brink of financial ruin when she accepts the job offer of a lifetime. Jeremy Crawford, husband of bestselling author Verity Crawford, has hired Lowen to complete the remaining books in a successful series his injured wife is unable to finish. While sorting through Verity\'s office, Lowen uncovers an unfinished autobiography Verity never intended for anyone to read—pages filled with bone-chilling admissions.', 'products/mIYSwBNG1FDnVbXdQASqwF9oh5n1bnqYLoXsg8vU.png', '2026-12-09 19:52:48', '2026-12-09 19:52:48'),
(101, 3, 'The Cruel Prince', 'Holly Black', '9780316310314', 'Paperback', 384, 699.00, 10, NULL, NULL, 0, 'Jude was seven years old when her parents were murdered and she and her two sisters were stolen away to live in the treacherous High Court of Faerie. Ten years later, Jude wants nothing more than to belong there, despite her mortality. But many of the fey despise humans—especially Prince Cardan, the youngest and wickedest son of the High King. To win a place at the Court, she must defy him and face the consequences.', 'products/9LKG8FO9mtf9sa6lqdklbElxle5jPIULJyBM8eod.png', '2026-12-09 19:57:00', '2026-12-09 19:57:00'),
(102, 2, 'Thinking, Fast and Slow', 'Daniel Kahneman', '9780374533557', 'Paperback', 499, 899.00, 10, 'Bestseller', NULL, 0, 'In this international bestseller, Nobel Prize-winning psychologist Daniel Kahneman takes readers on a groundbreaking tour of the mind and explains the two systems that drive the way we think. System 1 is fast, intuitive, and emotional; System 2 is slower, more deliberative, and more logical. Kahneman reveals where we can and cannot trust our intuitions and how we can tap into the benefits of slow thinking in our personal and professional lives.', 'products/8C87BHtgNLhXebXt9tGd1qNViIQ04gcAb7MiM7uL.png', '2026-12-09 19:57:43', '2026-12-09 19:57:43'),
(103, 9, 'One Piece, Vol. 1: Romance Dawn', 'Eiichiro Oda', '9781569319017', 'eBook', 216, 350.00, 58, NULL, NULL, 0, 'As a child, Monkey D. Luffy dreamed of becoming King of the Pirates. But his life changed when he accidentally ate the Gum-Gum Fruit, an enchanted Devil Fruit that gave him the ability to stretch like rubber—at the cost of never being able to swim again! Years later, still vowing to become the king of the pirates, Luffy sets out on his adventure in a small rowboat in search of the legendary treasure known as the \"One Piece.\"', 'products/mIB6NnFeRU3qAQO5UyPE2xgwjL3ybuZ38kiHOT1u.png', '2026-12-09 19:58:20', '2026-12-09 19:58:20'),
(104, 8, 'The Very Hungry Caterpillar', 'Eric Carle', '9780399226908', 'Hardcover', 26, 650.00, 43, NULL, NULL, 0, 'One sunny Sunday, the caterpillar was hatched out of a tiny egg. He was very hungry. On Monday, he ate through one apple; on Tuesday, he ate through three plums—and still he was hungry. Strikingly bold, colorful pictures and a simple text in large, clear type tell the story of a hungry little caterpillar\'s progress through an amazing variety and quantity of foods until, full at last, he forms a cocoon around himself and goes to sleep.', 'products/j7gmNs5AtTHInFRGBDyAZnFxHakREhZcASmRBitR.png', '2026-12-09 19:59:04', '2026-12-09 19:59:04'),
(105, 3, 'A Court of Thorns and Roses', 'Sarah J. Maas', '9781635575569', 'Paperback', 448, 749.00, 57, NULL, NULL, 0, 'When nineteen-year-old huntress Feyre kills a wolf in the woods, a terrifying creature arrives to demand retribution. Dragged to a treacherous magical land she knows about only from legends, Feyre discovers that her captor is not truly a beast, but one of the lethal, immortal faeries who once ruled her world. As she adapts to her new home, her feelings for the faerie Tamlin transform from icy hostility into a fiery passion that burns through every lie she\'s been told about the Fae world.', 'products/nfpN9tTDXBOteCGH9T9UbHqA1EcvMsJFXnDOuMog.png', '2026-12-09 20:00:11', '2026-12-09 20:00:11'),
(106, 6, 'The Martian', 'Andy Weir', '9780553418026', 'eBook', 384, 395.00, 67, NULL, NULL, 0, 'Six days ago, astronaut Mark Watney became one of the first people to walk on Mars. Now, he\'s sure he\'ll be the first person to die there. After a dust storm nearly kills him and forces his crew to evacuate while thinking him dead, Mark finds himself stranded and completely alone with no way to even signal Earth that he’s alive—and even if he could get word out, his supplies would be gone long before a rescue could arrive.', 'products/5a411vAm7F74wzSfFSGMk1f7taBW4QTQlXN2sqLS.png', '2026-12-09 20:00:51', '2026-12-09 20:00:51'),
(107, 9, 'My Hero Academia, Vol. 1', 'Kohei Horikoshi', '9781421582696', 'Paperback', 192, 599.00, 10, NULL, NULL, 0, 'Middle school student Izuku Midoriya wants to be a hero more than anything, but he hasn\'t got an ounce of power in him. With no chance of ever getting into the prestigious U.A. High School for budding heroes, his life is looking more and more like a dead end. Then an encounter with All Might, the greatest hero of them all, gives him a chance to change his destiny.', 'products/zoEzBDIDVasdo0RaeVyJNyeQ3TIAlyYf4ozSa3tj.png', '2026-12-09 20:01:23', '2026-12-09 20:01:23'),
(108, 5, 'The Girl with the Dragon Tattoo', 'Stieg Larsson', '9780307269751', 'Hardcover', 672, 1299.00, 2, NULL, NULL, 0, 'Harriet Vanger, a scion of one of Sweden’s wealthiest families, disappeared over forty years ago. All these years later, her aged uncle continues to seek the truth. He hires Mikael Blomkvist, a crusading journalist recently trapped by a libel conviction, to investigate. He is aided by the pierced and tattooed punk prodigy Lisbeth Salander, and together they tap into a vein of unfathomable iniquity and astonishing corruption.', 'products/jFwDV4AmGaSr4YcLpJnDXrA3PbVwTaWc4XBhtf0N.png', '2026-12-09 20:02:02', '2026-12-09 20:02:02'),
(109, 1, 'Where the Crawdads Sing', 'Delia Owens', '9780735219106', 'Paperback', 384, 699.00, 10, NULL, NULL, 0, 'For years, rumors of the \"Marsh Girl\" have haunted Barkley Cove, a quiet town on the North Carolina coast. So in late 1969, when handsome Chase Andrews is found dead, the locals immediately suspect Kya Clark, the so-called Marsh Girl. But Kya is not what they say. Sensitive and intelligent, she has survived for years alone in the marsh that she calls home, finding friends in the gulls and lessons in the sand.', 'products/wE2LEiRo04LrjCF5ZuKmq55hD9bhPOMggfJP07R4.png', '2026-12-09 20:02:30', '2026-12-09 20:02:30'),
(110, 9, 'Haikyu!!, Vol. 1', 'Haruichi Furudate', '9781421587660', 'eBook', 192, 350.00, 10, NULL, NULL, 0, 'Ever since he saw the legendary player known as \"the Little Giant\" compete at the national volleyball finals, Shoyo Hinata has been aiming to be the best volleyball player ever! Who says you need to be tall to play volleyball when you can jump higher than anyone else? After losing his first and last volleyball match against Tobio Kageyama, Hinata joins Karasuno High School\'s volleyball team—only to find that his sworn rival is now his teammate!', 'products/kNm3qA2QaHoOtw0FTj1WNr1Qr4KJyHyKXfqFbx9y.png', '2026-12-09 20:40:20', '2026-12-09 20:40:20'),
(111, 8, 'The Giving Tree', 'Shel Silverstein', '9780060256654', 'Hardcover', 64, 799.00, 67, NULL, NULL, 0, '\"Once there was a tree... and she loved a little boy.\" So begins a story of unforgettable perception, beautifully written and illustrated by the gifted and versatile Shel Silverstein. Every day the boy would come to the tree to eat her apples, swing from her branches, or slide down her trunk—and the tree was happy. But as the boy grew older, he began to want more from the tree, and the tree gave and gave and gave.', 'products/OO5pPvFEO1cDLtOA8WGsZJYT1tF1zDcXpSoVy8Ku.png', '2026-12-09 20:41:09', '2026-12-09 20:41:09'),
(112, 3, 'Six of Crows', 'Leigh Bardugo', '9781627792127', 'Paperback', 465, 749.00, 94, NULL, NULL, 0, 'Ketterdam: a bustling hub of international trade where anything can be had for the right price—and no one knows that better than criminal prodigy Kaz Brekker. Kaz is offered a chance at a deadly heist that could make him rich beyond his wildest dreams. But he can\'t pull it off alone: he needs a crew of six dangerous outcasts to break into the impenetrable Ice Court, if they don\'t kill each other first.', 'products/r8ehku3s8sJApxG5obv3kXeROo51BJozNtK4QGFt.png', '2026-12-09 20:42:18', '2026-12-09 20:42:18'),
(113, 7, 'Ikigai: The Japanese Secret to a Long and Happy Life', 'Héctor García and Francesc Miralles', '9780143130727', 'Hardcover', 208, 950.00, 10, NULL, NULL, 0, 'According to the Japanese, everyone has an ikigai—a reason for living. And according to the residents of the Japanese village with the world\'s longest-living people, finding it is the key to a happier and longer life. Having a strong sense of ikigai—the place where passion, mission, vocation, and profession intersect—means that each day is infused with meaning.', 'products/8QBeeGfW3sHToYatJztIqt6UewwdvU4lYEZZArK4.png', '2026-12-09 20:42:48', '2026-12-09 20:42:48'),
(114, 7, 'The 7 Habits of Highly Effective People: Powerful Lessons in Personal Change', 'Stephen R. Covey', '9781982137274', 'eBook', 432, 450.00, 27, NULL, NULL, 0, 'One of the most inspiring and impactful books ever written, The 7 Habits of Highly Effective People has captivated readers for decades. Stephen R. Covey presents a holistic, integrated, principle-centered approach for solving personal and professional problems, revealing a step-by-step pathway for living with fairness, integrity, honesty, and human dignity.', 'products/rtfBrEwaJqOTKu5Nud6bhKzjl8jEpIj7iwcBg1qV.png', '2026-12-09 20:43:52', '2026-12-09 20:43:52'),
(115, 3, 'The Name of the Wind', 'Patrick Rothfuss', '9780756404741', 'Paperback', 662, 799.00, 43, NULL, NULL, 0, 'Told from the perspective of an unassuming innkeeper who is secretly a legendary figure, this story traces the extraordinary journey of Kvothe—from his childhood traveling with a troupe of performers to his years surviving as an orphan on the streets and eventually studying magic at a prestigious university. Along the way, he searches for the mysterious beings who destroyed his family while building a reputation as a gifted musician and arcane scholar.', 'products/e0FmYbaIFvgevbZUq7kZTeZ8Y6rVPGwcVxPwELZr.png', '2026-12-09 20:44:41', '2026-12-09 20:44:41'),
(116, 6, 'Why We Sleep: Unlocking the Power of Sleep and Dreams', 'Matthew Walker', '9781501144318', 'Hardcover', 368, 1299.00, 12, NULL, NULL, 0, 'Neuroscientist and sleep researcher Matthew Walker breaks down the latest scientific discoveries explaining why sleep is essential to physical health, memory, creativity, and emotional resilience. Drawing on decades of laboratory research, he explores how circadian rhythms work, what happens during dreaming, and how chronic sleep deprivation quietly undermines nearly every system in the human body.', 'products/6WBcM8D5Zi6K7fZJpQTDEEXC2PcvVDfE0JhW5DR0.png', '2026-12-09 20:45:21', '2026-12-09 20:45:21'),
(117, 8, 'The Little Prince', 'Antoine de Saint-Exupéry', '9780156012195', 'Paperback', 96, 495.00, 10, NULL, NULL, 0, 'Stranded in the Sahara Desert after a plane crash, a pilot encounters a mysterious young prince who has traveled from a tiny asteroid far away in space. Through conversations about a cherished rose, a wise fox, and the peculiar adults the boy met on neighboring planets, this illustrated fable reflects on friendship, love, and what truly matters beneath the surface.', 'products/DyS6x3jqhttdTgyIcuIfMh1rRBoF6qPzJnKQH3bP.png', '2026-12-09 20:46:13', '2026-12-09 20:46:13'),
(118, 4, 'The Hating Game', 'Sally Thorne', '9780062439598', 'Paperback', 384, 395.00, 98, NULL, NULL, 0, 'Executive assistants Lucy Hutton and Joshua Templeman sit across from each other every day at a publishing company, locked in an endless series of petty office games and passive-aggressive rivalry. When both apply for the same newly created promotion, their workplace truce collapses—forcing them to confront the thin line between fierce competition and undeniable attraction.', 'products/LAIOH9tc32FIZbqbp8ZtXGyjTPPT4g8HMJjdT37f.png', '2026-12-09 20:46:54', '2026-12-09 20:46:54'),
(119, 3, 'Mistborn: The Final Empire', 'Brandon Sanderson', '9780765350381', 'Paperback', 672, 799.00, 11, NULL, NULL, 0, 'For a thousand years, ash has fallen from the sky and the immortal Lord Ruler has reigned with absolute power over a world of mist and oppression. When a scarred street thief named Vin discovers she possesses the rare powers of a Mistborn—able to burn metals to fuel extraordinary physical and mental abilities—she is recruited by a charismatic rebel leader to pull off the ultimate heist: overthrowing an empire.', 'products/MPT7ziT5lTAnVEkUvfbqo4g0to2St7iFYI9m3Fz3.png', '2026-12-09 20:48:23', '2026-12-09 20:48:23'),
(120, 6, 'Clean Code: A Handbook of Agile Software Craftsmanship', 'Robert C. Martin', '9780132350884', 'Paperback', 464, 2450.00, 38, NULL, NULL, 0, 'Even bad code can function—but if code isn\'t clean, it can bring a development organization to its knees. Software expert Robert C. Martin teams up with colleagues from Object Mentor to distill their best agile practices of cleaning code \"on the fly\" into a practical handbook filled with real-world case studies, showing developers how to transform messy routines into readable, maintainable software.', 'products/ispWUUnq4FwFDyharPD5acucABFe4Jvw9x82b5me.png', '2026-12-09 20:49:07', '2026-12-09 20:49:07'),
(121, 1, 'The Kite Runner', 'Khaled Hosseini', '9781594631931', 'Hardcover', 371, 1199.00, 10, NULL, NULL, 0, 'Set against the tumultuous backdrop of Afghanistan from the fall of its monarchy through the rise of the Taliban, this deeply moving novel follows the unlikely friendship between Amir, the privileged son of a wealthy Kabul merchant, and Hassan, the loyal son of his father\'s servant. After a devastating betrayal tears their lives apart, Amir is given one final chance at redemption decades later.', 'products/sSH1ZAcMCkzao6eATHTILX3Wpi0gubZM0csMAuEX.png', '2026-12-09 20:49:39', '2026-12-09 20:49:39'),
(122, 5, 'And Then There Were None', 'Agatha Christie', '9780062073488', 'eBook', 264, 320.00, 10, NULL, NULL, 0, 'Ten strangers, each harboring a dark secret from their past, are lured to a secluded mansion on an isolated island off the coast of Devon by a mysterious host who never arrives. Cut off from the mainland by a violent storm, the guests begin dying one by one in accordance with the verses of an ominous nursery rhyme—and the killer must be one of them.', 'products/IhBVZkmXLh1dX54GM13slJL0uUkfRR0K20jlBpJx.png', '2026-12-09 20:50:23', '2026-12-09 20:50:23');







CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;





INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('24cx7F9Ts3IBArDkROLJZgJlyaNlK3HQGzrk5G6N', NULL, '127.0.0.1', 'facebookexternalhit/1.1 (+http://www.facebook.com/externalhit_uatext.php)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHh2eVhGcERjWmhBSk5aRjdrd2p2bnN0UHlMR0RQSzlkRHpCOXN5QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796880957),
('4UYLXD8t9L0FREktZ4PxACLcppDEIqZvm4RarCyL', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0ZnNGJNdXpPMThRbUthQk5RSXkxbGYwc05sWlppbEE0VzNtQ1JyYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9ib29rcyI7czo1OiJyb3V0ZSI7czo3OiJjYXRhbG9nIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796880850),
('gP9Hv6qLwtdKnIOlwSopkXNhbPOgQRPDEP5mj5pj', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Safari/537.36 EdgA/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3daUDdWRkhySFZUQ3F2Z2YxeWg1b25mQ3IwVEV3NXhLaWN4TkIzOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796881016),
('piWfgMymLQgpS7PcqfOiUrbn2FrJiLKRJxUvZHyx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFdlVTBCWEZBbkoza1B4a3l1OUxwN2JDZFlOMGtCbDlNUFFpVG9RUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796880947),
('preDRcRsuL1Mrd1SFA80h96hUFWDwgECFZih83cf', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 16; V2434 Build/BP2A.250605.031.A3_NN_V000L1; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/159.0.8154.56 Mobile Safari/537.36 Instagram 458.0.0.0.152 Android (36/16; 300dpi; 720x1608; vivo; V2434; V2434; qcom; en_US; 1128940071; IABMV/1)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjFWWERyS29XY2l4TVJlbkRHbkJ2OWkxTHhyOGVLVDY5elVMVnR1ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796880982),
('Q1G3OL0L0uxUUpHkJ7hfqXezord3cHKPW4pDX7Z2', NULL, '127.0.0.1', 'Mozilla/5.0 (Linux; Android 15; 2312DRA50G Build/AQ3A.240912.001; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/158.0.8127.66 Mobile Safari/537.36 Instagram 457.0.0.55.73 Android (35/15; 480dpi; 1220x2712; Xiaomi/Redmi; 2312DRA50G; garnet; qcom; en_US; 1122313609; IABMV/1)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1hIbU51d081Q3NLZUJ4ZmIyUnFtbHJsNUp2MXU0OTdiRHZabXY0YiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796881116),
('xDp4nqFhnrMG7zPPWcbXecpm1WOfMJbtQgpw9cRY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiblNKYlpZV0NKMnpTdWZkQ3FqT0dKYU1CMWxHVUEyV2Z5bFlZcEZLMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ib29rcyI7czo1OiJyb3V0ZSI7czo3OiJjYXRhbG9nIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo0OiJjYXJ0IjthOjA6e319', 1796881144);







CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;








ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);




ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);




ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_name_unique` (`name`);




ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);




ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);




ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);




ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);




ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);




ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);




ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);




ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);








ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;




ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;




ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;




ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;




ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=123;




ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;








ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;
COMMIT;

;
;
;
