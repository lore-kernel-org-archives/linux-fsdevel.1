Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359662;
	b=TAE4aoKg6yZ85mjlK2GczcgektycWpWd+6XCwxTFQdv6bdr8e+4fAHrNDI9dJMVqasxd
	 xEN8RrU85ihFh7uWuRc/ye1x4rGnl2OBJj3sDkH/dqU6v4soxUV0I9ZVVhBzmVoT/Ecx8
	 s615/UJi74D/qOIwJitMzIE4hOBwERg1wzbqYajCI7pZHwVv/2WETI/6/hc16sYM0Nsxo
	 XE102ppooZ3r0l8ceHz4ZJ4SeszyY5GTbVaW4e8A2qAOa7JkSGHqBoNmAHVwedm2ynhYv
	 pJcC0SKw98N/YeW89UNtdjwAgjE97ky7pJvuGfW7yuO1GtX8PAotQDwf8/qdsEuVbIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359662;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rZ78EphX94dJuLo+R+RHXfgH8RCngkxQQmGpN/L9gmE=;
	b=uQEtDYSzLLumvFr7wuoTZBeMVRdpi1nDDfXzp/4cqbwYj/6FCHH2ZSakkElTvIuZqnlN
	 TOg3xlyMFr7znw78xvHB3t/mtp/vizCg0Bxy21iuCPW8mbZ+2XFcj1JOqOVbZifVehZqt
	 fBpfjUUxV5Y4izWjPWeci9u9CHJpkwZt3mpiuL18RZ+lZQRRnMKfbKoS38Wj9LR9vzfAg
	 IboTuO7hDhszuscZZ1XULpuYkAbo/KHGirSoNgFF8LEhJ9NLne76qdFHzu3DLrQfa+jCD
	 FcJVDJH077Lwbafdsi97Eu/Ds01UAZjlFUxJ/FgDeSSuOtQT2z0TIvN6L4O5xkH1Uuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=Av8YGIOM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.95
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022095.outbound.protection.outlook.com [40.93.195.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A074606A32D;
	Tue, 15 Dec 2026 18:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A074606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=Av8YGIOM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hch4hBq41RBe0Uit3OPg/p7KndQYF33gGPb0Wd2OkBvgx6zRUEvS7OdRNGkx59+tMpyyKnVEmBS3a3ekU95ukzP6oiIzDmntV3D48uJytjPrdOlDz0waI0RepukaPA2fZAJsMmP38+43rARzqlyk7dO6LMPuhT5Lpar+UZHH2TTy5pG5SMpzE+XPIHqPOeVtOYT3TAubZ6uNTRSL0M1uxGH/RuKBbwIkHP2fvlG0sfcrKupPvWCg/9y4BX2O/oS65QKffSVGRWHPzYS78ndeJi6RE23bCga8s/N+6djbVDd++2JCGzum6OrQ5uEWbAqc8n2eELpyObl4x+3kZ3Lpnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rZ78EphX94dJuLo+R+RHXfgH8RCngkxQQmGpN/L9gmE=;
 b=brm6f186htob/NBvxwtycxkkYLQMM3gKQa6mCpYUvsTn+ZJWrJQm1tttdUOQ8sy5s4pnXGUd1xy9oqmhe7JuFJFQhRvDvDzvnAMUaA0/Oe3MuGLjM3s5I8X7sW8PVnaZ9wMs4gperul3CIfz33gbzwE/W84VV1K2lp69wwhl6HQ0VQ2Q43afVArOUFtVWbgWdGZqT4E8IuAz7xYSjjdhoRYv0/8Q7p9fmeujnZAgEjY0ZdANkki1q+jV3W5PjckuEaUo01iA3AkwmD4v6pv4xULqeGL0+WjuZqbVgpN/MSyM10g4tJRSDi6oPtuj+H7sQgPzx0XK/3ytf0Ag72ZLLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rZ78EphX94dJuLo+R+RHXfgH8RCngkxQQmGpN/L9gmE=;
 b=Av8YGIOM0Yb/E6j4M8lFyZrNu37jcvAhAV1YIa27lc+rOMsUrtXgxlaV+aCWa5ygX4TiJu83VMhNdgt0gHzN5ErPkJ72yUOk8O1HxyYgXGItYKlQd9JhEivSlf8D9ov62cW8FhUY5rwm0bfnYIEYwMCZc97MchEd/iN6GVvjK8wHZ7eHUdZFxDqRWNY+wPmdKWljGn8Rqf3ZW89FCdYC4BaZUrirz1akFRURe5CdMaZ2DinLKYBJyiYQO2wcMRU4gEq/jYQcx7Xn6IgnHv1IWZZ7UdyO5dAweY7MIkxzsFwdq1Mf5XEbtc6L8qpM8nMgLZIrR3uvz/v1LLpI1PCEww==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by DM3PPFC410516CC.namprd22.prod.outlook.com (2603:10b6:f:fc00::e47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 15 Dec
 2026 18:34:17 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:34:17 +0000
From: John Day <jday@21sw.us>
To: stable@vger.kernel.org
Cc: majortomtosourcecontrol@gmail.com,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Josef Bacik <jbacik@fb.com>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Sasha Levin <sashal@kernel.org>,
	Julian Sun <sunjunchao@bytedance.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 6.12.y 1/2] vfs: Remove unnecessary list_for_each_entry_safe() from evict_inodes()
Date: Tue, 15 Dec 2026 10:34:05 -0800
Message-ID: <20261215183406.4039478-2-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215183406.4039478-1-jday@21sw.us>
References: <20261215183406.4039478-1-jday@21sw.us>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BL1P223CA0005.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:208:2c4::10) To SA1PR22MB4335.namprd22.prod.outlook.com
 (2603:10b6:806:386::16)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR22MB4335:EE_|DM3PPFC410516CC:EE_
X-MS-Office365-Filtering-Correlation-Id: 48cd059c-8637-4eec-c0fa-08df5ada06b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|23010399003|1800799024|366016|261022105027099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|80162021|56012099006|261028144727099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oTfvS1TyYpb+98AgSM2g3JFIF/cJGIv8iQFZBwh4tfo9Bk0Gfh0WmaHolJ5UF+ohCZhhly5NRGNtOcpe7+OMs1KigXjkr0SybyJQGU5BZQMVjZ9U6Plj1r4IUU/CWM8JwWFrzw52WM/qJEgp9ozy/jB2yxjJS5fJA4K6RtF0f/0bfB+Su07U2kgL2utOYpgkHpzXxpAjcXPXFQyT8gJExtW4lrDa0h1B4kiQiYYgCGS6bM+ujppVJ+X30frl4cQZUSPuAHNBRbiAhDBB4bLUrxodzdmOZyLbGna9wQGc71ue+cOJbr7MtjkbGjsDTPiK6JVxr9rNppvlOqfUZf3aSwEvZNOckg9zp5Q+aHJKe9utyw3H5HuDVdeQtPCpeithD97xBU3+tWB8W2jLmgz4ATv+BOQg0MTYFEhingIlHpRCtx5kEC4Ffd/GfOU1GdK2toE25G7DMHIDVPenupXweMiG4EfHiHU2Nbae6gLt3flJAAmylm/WyXe2Zo/mKr4t7C1d6n1VfXcu2iISWSbb7PgsOZhWIvfzk2L9cG2sDKMpDAADuBwvURY+k0hTOnbRlBuMLMYyt9X9lHJLKW+rN0KHWJmQr1lRCN+JamAs8g2PAt5xnIebE0YQFZBmAE226Y25wWL8rvUDun8hVagGoO/7ur4D9NzK+Ojw97U9leU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(23010399003)(1800799024)(366016)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(80162021)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?51lnNtMcjtidOTvLrMBpFIz4xAuldmdRZVMZVfW/W046WoBC/ez35Ole6qn9?=
 =?us-ascii?Q?Y1bba8JBzshKI6AbJYtK/K0yrvLkSPdDcWttA5n6LYzb0QKu7LczE0Eu7bCV?=
 =?us-ascii?Q?f4OAzxPYC7wsjBL9tmEO1PPnZBx1LbMDT60XrqSWn+RFTvSSFAkdtrngW3lJ?=
 =?us-ascii?Q?+vJuuJwrOvOmG9NqXhYbi9t1nvV+74c8hRTObkTtXqfoxfarptK7AXSTwzMf?=
 =?us-ascii?Q?MoFWU1zDeZmWFZSqYb8CRCqxFzcgXwLsILYyHDamntdf7+iKi8SGiHudBBeV?=
 =?us-ascii?Q?UMNWYpAqjAER3SCAMr74k9SOUi1MOa5mk78yUJmJg/iUMkgY8aJg+bBsuTJe?=
 =?us-ascii?Q?3S2URALTC5qWUSyL0usWCK79Ut/JtcV9/G+vS1ThIS98MAuNL1uYXUbZfaPU?=
 =?us-ascii?Q?PX/6g4EzEG/FBgac1gAj6nHaRefyknjkocmxFUQJX5DJaXPIiclf+OTNoBO/?=
 =?us-ascii?Q?GtT3jFE82O3VNLuoWbrB+LRAR7DsnjWpr98VIKjdF2ejWjiCLNPNuF4xxwwH?=
 =?us-ascii?Q?TBYwOq4lOU1yVD8PRGjdE+uo6b5Xk2t/zpkMRh/BS0hGR82MM10drsKmXm3h?=
 =?us-ascii?Q?AplDdyvqZQPA1CAH6nWdxTHNOGTbZ/GilOp2lP6vHnZHHjKi4hIFuLMqyIGx?=
 =?us-ascii?Q?C7gAgMeC5V9y5tyFvhkTAwvyxI3Zgqn97bKnaq+W/q+GLmFmFK6Y+1ZGQRmm?=
 =?us-ascii?Q?YaFa50pfA/EDVI5QNScfpUQa6QBAElb//wT97m0l/YHaO56U/qWFskgIONa/?=
 =?us-ascii?Q?8lEHIQEzWbLww7MVoUVy5pja6TSLbm7oqmHsfko4na+Km8nHfWrXjRAldjtZ?=
 =?us-ascii?Q?3id+sMAMCzJR0MHcT1FYtNd3Cqis/i+GhhqUCyZ0+/sBeZBBcRn4SUSpFxJ7?=
 =?us-ascii?Q?tCFzymPX73s+vdKclQdg7+YmVTY4qN6/9wbw4NDUcNNgh+c6e21wl7jPOAbv?=
 =?us-ascii?Q?DcJAkzw0yP1k8Gcr7QWZv/On+GOyv1Tmr/oD4MZVR2U9N2DWuFc4eRK4Ix8l?=
 =?us-ascii?Q?xFFKp452jIUJs1EvxOE5FY3RH1coomVJ6ylepIdhWKg9tjfv86ig2qKSRN0D?=
 =?us-ascii?Q?o4qQFLCMpVzrL3DVsbLFIw1ruYY6Ndbsrzg0PHZ+ezKGWAx9H63oKxC/1svH?=
 =?us-ascii?Q?jN3/B6KlA8yAxIAaBA6FWYVDKVYiZc3d1CxRm4/cnvQgczgNfJ0vWU8wfNpJ?=
 =?us-ascii?Q?8kREkTkL5geOr7dhnMa+h9CIrCsAg4jIm0V802fuNxWIJN6QpDwGmsJvdoFV?=
 =?us-ascii?Q?Z7thkr9pmoad4ZCoeq1Z7DVrofU4js1qFXajDrr0I9/pv5PqnAezYv/TXnCJ?=
 =?us-ascii?Q?xKrZEjQwa08e9sQbOVimIc0Ym1XpSY8sNXlOkdeyL3xVd6Ed6GozomBQbIG6?=
 =?us-ascii?Q?c1en/w0BxKL9qUnv1OsYLRS16C67qrtp/uDe1+OG0jak5ls4NHQ3n0f1PP9s?=
 =?us-ascii?Q?BWy2eAIZxT4wrOf702QVg4XY2TNe4ID+91R+T83ui5TQr/qhxw43W50nFY6b?=
 =?us-ascii?Q?eQPil5uokyUqLcCPJRBvdITmQro3Kn6M/RARecdx/1nqv01kgVE3xrvLDZRa?=
 =?us-ascii?Q?2MkUbNL7E4rn95kh65iQDUJLqxlvwcwD00ikm8q49w4Tb8doiNMdzT03gYXz?=
 =?us-ascii?Q?xlCrEWPmk3myeN7A7QbfZMJkjQgc6J6L+CenAxVa5xPi4mqQ3riWB533z9Ir?=
 =?us-ascii?Q?pk5fV5S7LihyMbGtR9xbWYIyazLyqNQq5mzTIczNexh4DROe?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: 48cd059c-8637-4eec-c0fa-08df5ada06b3
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:34:17.4802
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mo1M0ItB6fS8DHnYvpckduuuy9jPiA/hKOsqsonMnYHUWwOjaiar2bas8370P6lf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC410516CC

From: Jan Kara <jack@suse.cz>

[ Upstream commit 3bc4e4410830d556b0f40dfa6671bfcaeacc1599 ]

evict_inodes() uses list_for_each_entry_safe() to iterate sb->s_inodes
list. However, since we use i_lru list entry for our local temporary
list of inodes to destroy, the inode is guaranteed to stay in
sb->s_inodes list while we hold sb->s_inode_list_lock. So there is no
real need for safe iteration variant and we can use
list_for_each_entry() just fine.

Signed-off-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/20250709090635.26319-2-jack@suse.cz
Reviewed-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: 7459c0218742 ("fs: avoid repeated scans in evict_inodes()")
---

Notes:
    Backport to 6.12.y of upstream commit 3bc4e4410830 (mainline since v6.17-rc1).
    It is a prerequisite of the next patch in this series.
    The upstream commit applies without changes.
    6.18.y: has it (upstream since v6.17-rc1).
    Compile-tested on arm64. Not runtime-tested.

 fs/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/inode.c b/fs/inode.c
index a9a038c863d3..79f5f39a6ec2 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -783,12 +783,12 @@ static void dispose_list(struct list_head *head)
  */
 void evict_inodes(struct super_block *sb)
 {
-	struct inode *inode, *next;
+	struct inode *inode;
 	LIST_HEAD(dispose);
 
 again:
 	spin_lock(&sb->s_inode_list_lock);
-	list_for_each_entry_safe(inode, next, &sb->s_inodes, i_sb_list) {
+	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
 		if (atomic_read(&inode->i_count))
 			continue;
 
