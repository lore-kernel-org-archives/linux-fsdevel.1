Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359659;
	b=I0Fznep8ZkWZY/7Zy/Ockhs7LwwUFO+oVAaDt2xACLo2g57Ie9BHTPcnXy0/ZANToTEx
	 MBj5CSLnz1RxxgkYBiAW7Q4MgelfMXUgc9qY62SuOhIcLq8ZweWXVeoNi7ybwGRbaLhOd
	 DcyL9T+K5m7QInBuRSmy8jyqCj7x5Dvwn2EklqOQEGA5hilooAReTnK/cT3x3ujoL9jqx
	 UVOu8TgeYEkRFIHSLQuDeu8DXis2yBMvZdm0jy3WH1W/TivAnsr35uRmJh3XxOXV/BV9E
	 ag7XsI9GbBs1e2VlRfh5j3Y+wG+n1VysVYbGxCfNN4Y6XZrug/n1CWizjtuZ810Zzaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359659;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DZfJm5XWVkEvRxhR3fJyF0QmLUkefsqpqiyTn892jq4=;
	b=HWuGUGhZGe1VrPCzUWASPlJjJN1gHmIHXDTbR+wuMSXDZbwpoHNTu08mZafbJn4v9f7Y
	 o7NCBwiloEJFtCXqI9FHKhnBl8yAaU3/WB299PB26jMCpeNddeHQR7akU9+FFmyZ83UJG
	 e8uh+xQCqa0h7XH+E+mJKnYNnVzvdX8KatUuVUK7xyTHgpDVeuzpf7TvofvS1KpwPNIS+
	 PJjURqR2TuuJLdzfx2Jh9YVHb+wvEMTy8epjj1H5mCRNyd81W+XaU3SEcdtfZ6tcCnvt/
	 8HEI8OpG7Kqzu72xSqY//WWoVzql/JGyccLEyfnviBKKM08XuaC7xCuGmf9MD2PLCAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=pfbHCWfM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.95
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11022095.outbound.protection.outlook.com [40.93.195.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2703560A260E;
	Tue, 15 Dec 2026 18:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2703560A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=pfbHCWfM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C3svkvaRu4nAwLrZccFf63NGO80j0VDy8V6xBEyXmbQ6MdBfeMuu5xyUVJF98xutbGwqO6IndiHxkVsiMr0G/sxkzWTccFXGWHATelcBlgv8DV3Av+xYwAEIIi5Wie/QvmNNtZqFBlqaDkOyUk11kcFx34+6f3Ajphy4joJXsql6MrIR+fwhbX7Ezhf7kFqNWJ9wvaKJoLANQ1VpNX9SrIBnVk4EwgTPb+OIvfGmBui0is95Ag4z3b3KNACRRk7B/jiy012h140Lxd0DQmv72vr7A7TrqU/GF9NC9jTAapDFmDBZ7oSpksWiw03EOvPWVdybNm67/AALpxWRcuLjzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DZfJm5XWVkEvRxhR3fJyF0QmLUkefsqpqiyTn892jq4=;
 b=LhiI7hdGU4TeLpK07sCBZBtIFUwNV9n5Krd/Pi7OaJeSB6W6k3l7BVJ2JXBOq1HYAhi+0XMuNLFoGLYGI3K8XNec815FJMuSJ7qN5/QTMCgxxgPUCKJG7ORFM+5x2qazT5zTcj9sX2y7BenKckfMfTGW/eZfKLlK15OOLhHauZ3atfXvRqNhqRcJxUsuepa58wEmZ0FaA6Mg1tqBVd5bSnGPw5CxEShQ2t/AI1drUc74VLPL+9cGC0BiPKOltB6CxT5ErRB5VGYeApVbVs3moySJ9LKBS7sICA18MnX+KT9p1uCx+7kbHJuBE+QIJ6PUKyCotP930VLeH7I3ltXbfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DZfJm5XWVkEvRxhR3fJyF0QmLUkefsqpqiyTn892jq4=;
 b=pfbHCWfM6PNAlJyVd2ci0bY9oScV99nZYmWYtIzs2jWKEoOEYYM1hy5P8KRmoq+ARd0DACsXIOhUYCT7GrKcbAFusBJ4uXL7boT/EiDhGgMmPSyM0BnFkHd3uwcQRMCZjLLetZuL9A1ET+lu6r9OKlw827VhxtwGzVHNxmrRdA0pDFz+2XrNe9B4WTlD43mx3rALwuui8kMD+rUtBuElBRnKetI3Bwr/lR9KMSUQ9UjCno1Xj7m1gd5B8SyRRBJrYz9jdwy2LVraTEYg/gQWlTB+DnEjD95cvNNAPnaK/vuft/3mqkowLnx5Xjp9Dxnf9XQGf/sOGVNscZjVQs7qOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by DM3PPFC410516CC.namprd22.prod.outlook.com (2603:10b6:f:fc00::e47) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 15 Dec
 2026 18:34:15 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:34:15 +0000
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
	Julian Sun <sunjunchao@bytedance.com>
Subject: [PATCH 6.12.y 0/2] fs: avoid repeated scans in evict_inodes()
Date: Tue, 15 Dec 2026 10:34:04 -0800
Message-ID: <20261215183406.4039478-1-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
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
X-MS-Office365-Filtering-Correlation-Id: 7a16b995-b9d5-4e3e-7497-08df5ada056b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|23010399003|1800799024|366016|261021121427099003|261021123027099003|261009223027099003|18002099003|80162021|56012099006|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5VjtqPqXAtpXZppo/+3eybZKZHgfGQ7Y3+0pdkj70rcIEJZSnkMqhaIjGFuvCwxSTTVhbBFovSIGbimA93J2ItHWgJwMdJiu2vFLByhgYNpajn4j6OHEw7DttkFjIKKvi46ogNmwPam8I+xrsz1/Zn6tJo/STEXHeEXA9DY8bu5RB5+P0YRCeSomKRk0U3JZT3aEpH8e8aGGcCeY7Osp06wiDG73ZVyc9KZ3w/F20BWu6zkVXdzAQHlFWZnvoQU5J8KzrdAeYuJDe+yzFW0syR2YX0mBAubG3a8NaRfJZYiyCTn70MQEW2TxDtn1whhvpmf0AVdUOT/f/NdG62yL3mDgs91Eck5edYQb9o9BuZc1JNtnIgvg/Hx3EDlXAco3XkvRwoCaIvES7z6QnilXG6yebQVwsssnLw/XwO75HEqqvWOOstgP7QU/5n+xCoRhL8E83XJcYZoqOW1tcdeUG4KbGtgi6Z/Ucm5ZJWBqN8jf7klCudcOz5ze8sZHxnLEL8W2HGRk2DbRMCqfJKAtKyAGteGdQOtZM7b7SajJ5VtB1SKdg9phU6JIkdzJr709pUl4gbkST2IXxIXy/KjeCowNOYtfSWXmVkuMgnBsme72PUH+ig2xd9s+Y5SH7KUKi0d2ocrFcPy6QWUQjh53VpIuclJMe+G1C1cS6BeClYE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(23010399003)(1800799024)(366016)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(80162021)(56012099006)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?2Br1bfUAsq8eEfUPHKty8Zw2XwhCTy4Y4iXm+yrm4Qih2GAywHSgWtycaR6l?=
 =?us-ascii?Q?NmZKqPTRrXIyy/3bJKI9EvCtywXOha+tvgasxPG6Jvx3/2fxT+JfPHuy2JY3?=
 =?us-ascii?Q?6BThcYKEqQX3PMn3NZFv9qWvfz8Vg7YMFWXGCYUeb/U1MYhuN3MvDZR9NowD?=
 =?us-ascii?Q?uN3zHFEYZyjyPpI7KVvysQAOwy0LMQ8PcF3KG62m2YlPcIuSrVzjexNgxxYz?=
 =?us-ascii?Q?VVmpkWBBYvTbEggaNhtfAeSGpMypkw59Oxtq3YG7rDIdYKm9n6kQPbN4Q080?=
 =?us-ascii?Q?vzyA8oDqSojAUoVAzcB+tLJ82H+VwBE7IPY1IWpVHNPtM3qZcoB4nfjuVPTt?=
 =?us-ascii?Q?/6oaN5Bz6XnDFNYU+qbzlaUYgLZJZ0x8tbTHg9+DDfqj1ZQqFgsBqL/VkhL3?=
 =?us-ascii?Q?rBQ8Dq/yeXZtn4HUGKqTea03qtseHf9ab7NOLzQxDY3dz0F6C1WjTCzme3fj?=
 =?us-ascii?Q?UHLRXVdXU2swPqRpx4T/YEo3KdZOOd+JJlefhXu3UgsAQ5X3qA11g/Jq/hEJ?=
 =?us-ascii?Q?n9jeRFQ1Agun2qvPvqnc0mEsPgl91RwIl0zCWwja3mU0xB6/JTGfRfdVaVyt?=
 =?us-ascii?Q?Fe01anwoB5YHKX12SzAoq5K0xl+XC7uBgm7Gna3p2ykXO/pF+yAdJ05I+Yku?=
 =?us-ascii?Q?qjk2283a0tplz10UW5MXK9dPUtxLUFdwI0gqUPHs44ta83JmYPCO2BlR+VbB?=
 =?us-ascii?Q?i3gkRm+xUPe3RkVMcMR+F566qJb2Mr6DuBy4dW3jaQjkiCHI4Z57HagW8M3G?=
 =?us-ascii?Q?6ijmrNUNX0V9IXzTrhGbFnerx8yC7kjKC3Fx9zHjtAohRhGZ7ECGV/oz0zJQ?=
 =?us-ascii?Q?Hn72tq8q5awc6KuD6aXhJR/Ra8KXKqU781ha6SHDE2uTxXrs5Bm1++1E/7Wl?=
 =?us-ascii?Q?+zdqGdyGtHv3RMFiMwMjsnqH0wt4GeSPbGnc5i+FFDFWxccWQP0qjeSoLVr7?=
 =?us-ascii?Q?hlIPCkGdycOSfZRCt22VQjzF+c+RPyTyi0Q6ZPS95mgZc1x7zPxmOSFwi88x?=
 =?us-ascii?Q?aMyydNn8g+zfgxfAG2wDTwvs2wGLrm9y4l/SdVGs9ZAyhVOAVrsU3HVk/t1c?=
 =?us-ascii?Q?FJyUV3aqub+CVc1ZyCnvtsAj/1RciCpYkkE3CGsyWH/KfZvXyKKp0hYSbe5n?=
 =?us-ascii?Q?beL+Vk+iroU//RfP/FI0+dEjVkXqIYN+mYdskis2NfCVaboJpbXK3DGRLeEU?=
 =?us-ascii?Q?Qwv4qA3vEhc7ND8RPNh8RER3HGIXUjkYpHBIN6N+OpJvW1psTQSx3Xop9V3h?=
 =?us-ascii?Q?rte2R/hZ7racNxFDssaZ1oXlh4ryv7ux8Ckv9fcqTObWeXAhGzqHiLpZfS1U?=
 =?us-ascii?Q?TFypjUsKrkC93VCal7xQjKGwZKUAdHDXpd2WmdBX8YIMDs07FKw0xv3axUR4?=
 =?us-ascii?Q?zIF/Fkyw4W0w2b5cg2tRZsiITHiQwXNhrRLZqN26yrO7NExCLtaHO+RwVrz2?=
 =?us-ascii?Q?UtFbCY+mRalvPd17vJ88fUFgdxHpBdBxsotxqQJ0oNreIJ3uoHJ1ikb1woHo?=
 =?us-ascii?Q?YXnZMpHkmQ4TIRFnhaRLCihEczEoyB93F9JwLWaX8bhUrHhrIuhglatlplrI?=
 =?us-ascii?Q?JToH7H5X/JRdA/mRmjbc8AtjDVgxWyNBq7ipExzrLeIy+f3PLIv3Y0kbvTJJ?=
 =?us-ascii?Q?5AATXkqS+8vma8Sky8Nys1dkeYbsAzvORiYSA7ssUPAYPH3sMQrlX1PcLuz5?=
 =?us-ascii?Q?CFSOEOvgkBNwtGphOSQ9eIIjzC4kSDA93a8rYpZn2P4aXFIk?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a16b995-b9d5-4e3e-7497-08df5ada056b
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:34:15.4212
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZDLl/fRvGeqgm79LuQ8UEi9pixmG4l73WvPzi8GDavqF8kBe/78JUhwK4EVehGzU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFC410516CC

This was previously attempted without the prerequisite backport,
https://lore.kernel.org/stable/20260930152422.027976780@linuxfoundation.org/

Backport of upstream commit 7459c0218742 ("fs: avoid repeated scans in
evict_inodes()") to 6.12.y (CVE-2026-98924). 6.18.y has it since v6.18.55.

Patch 1 is a prerequisite that is upstream since v6.17-rc1. 6.12.y still
walks sb->s_inodes with list_for_each_entry_safe(). With patch 2 the walk
goes on after s_inode_list_lock has been dropped and retaken, and the next
pointer that the _safe variant cached before the unlock can be stale by
then. Upstream reads the next pointer after the lock is retaken; patch 1
makes 6.12.y do the same.

Both are the upstream commits without changes.

Compile-tested on arm64. Not runtime-tested.

Jan Kara (1):
  vfs: Remove unnecessary list_for_each_entry_safe() from evict_inodes()

Julian Sun (1):
  fs: avoid repeated scans in evict_inodes()

 fs/inode.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)


base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
