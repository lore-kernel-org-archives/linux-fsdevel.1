Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798708799;
	b=FZjA4aCvt5rnUz35P69y/2sfgvporeBJvGGQEMyig8Jo1sMZJpBsFABhwh9VVp5HYEXY
	 DJr/uQwPPM8obHC/MxY2wb5ZmN2UyXuIniBKIvnIJVpzsJGsilbl0Xa+kw5PHZo8jqt2X
	 BaDyM3ga6D2YMVZkEktsI4A16Vs/RSSb4vgciosN63UQ9SxeJPu8eVUjb+5O8Wb0EBeu2
	 oG0ZZR3IxmEGidu5jzPoNTM1rNKbkVJcVhXK21ieXuzQKcSwPsE3KQS9+EsB/6sr55v3Y
	 P2rmVskRkArojTXdBGW0sB2QjKIcFtlP58aSNQg512jKccz0h2paWtTNt9p3T4/VvXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708799;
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
	bh=ST79LIOIrDeBchQt9hApiymf+RIfjJIPy3jkveOqLio=;
	b=lQwD1zzuip8LZLiwltFlX3JUUi+80REEzeZvoEmOyujTHXd1SkwBxjntsmVSDKi47Os5
	 EwBlZXcHNddrJZinECGK+htY5h7z5gmk4xklnrV0dSb0siBo9at2k9KrivCbwt3zMhtKw
	 2uLF6h70rBpvNkTJXpzPxXHTXOqq53HBpMqm7wAm1pDFmy7NWpPrOHsOQGQu6GZqrnYHv
	 gp4dz0a8yGLoQb10IbNEkz/MFQlU4KMHhlIUPQWzFxQkI8pnFC5tIC6q1l2VIbAceiy/P
	 Lm/yJ9bG9BsNfdld0kvDvIpZzHau+2xmRTYL8Jws66MJeQ76WeBSE6OTw9wWEKSCKWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kud4Berk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.35
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011035.outbound.protection.outlook.com [52.101.62.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A74606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 09:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kud4Berk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kmKmeAQdg4iVq1OWnm0ZkoNyTsGReOoiJmE9mXuFshbiiPWdbCB635nm/29pzMqfmmoZiO2jUn7Tn5c+8kLto4lAm39ColGMGOFAbyceSJp1ESpxBtj3YCTnwptLcdpq/IGTLluvm12+/Or0jfLa764iA6cTR1NKzPEtTRP1pTm/pzzDCFWXBCtHfgyYGhx2KEHMAKaK0+0U7YLzmz1eot74XfdQeZpbRkXE8QdnNQJRDVDZmC4dLXY2SkOjWs0w31rp1rsRaoHXyjlsDvT+Ul2NnXfZHHppRyzfGR0XSwhtDUBMFOpjVkx84BGFn8FeqPWGUI/NwYUzY43kwBi5dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ST79LIOIrDeBchQt9hApiymf+RIfjJIPy3jkveOqLio=;
 b=FHgdEqpYGRR7NvM5vzHUcMH4UBrlbjJi8kFLs5mdRB5JNT9JflFBkW2qAlvf3gdvwy14feJXAXATVad+plyb0qBnZZ/MQFDELflCEuszS2CtHqQzGO6w/5Qr6HWXnjzIEBs8tfkQw/rngvLnLuA/elT2XOS9JdZHPq89Bv8gf4Npjam1AzPh8A0y540TDehVlCmt9UjNDQPY52XZz2FhEXDa0H04hKnV/ahvTlOJeSNBdohe9rASgMb3H97oJZrLxJnZMBS35sOm+kmsM8SnZ4l1hiGDGtfNeREF4/HN5UnYYbMbI3HdfneLJVy0CFx27FaKeUsBB1QvtmMDhbyrow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ST79LIOIrDeBchQt9hApiymf+RIfjJIPy3jkveOqLio=;
 b=kud4BerkrDMsvwKg4yI3AAVdDid7oECFk1N/qwOvTL7gPBJTTUVOUCkwPBpW96cchGD+w1513f6hb4z9boCCW8puiWTTtPE8+E9JXveLuO+y04+OiqQWi98IrGpyq1w6/tYGMzcfRhJ6JXVYUhHdtEdBPmjtpHZasjciDk3WQN8zVCi/04eOtAirsYHKsh2e4IMJqhSc5gGaCZwT+VJNJjHy1qWfX1+SAlRuSy0w8DYNhK6lBQKGlTIy2wsJZsdsivq/CvIuv5UPSKo4NY6zjNYFL3raG9c2wyvPO30DOqwQdOoLmo71Pm4L4+sFLcjVzsZi/Yfowe3M7E+3VTY6kg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA3PR12MB899783.namprd12.prod.outlook.com
 (2603:10b6:208:621::11) by DM6PR12MB4281.namprd12.prod.outlook.com
 (2603:10b6:5:21e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Thu, 31 Dec
 2026 09:19:53 +0000
Received: from IA3PR12MB899783.namprd12.prod.outlook.com
 ([fe80::63e7:e9f3:6663:c1b0]) by IA3PR12MB899783.namprd12.prod.outlook.com
 ([fe80::63e7:e9f3:6663:c1b0%4]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 09:19:53 +0000
From: Richard Cheng <icheng@nvidia.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org
Cc: jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	kristinc@nvidia.com,
	newtonl@nvidia.com,
	Richard Cheng <icheng@nvidia.com>
Subject: [PATCH] writeback: fix use-after-free in bdi_split_work_to_wbs()
Date: Thu, 31 Dec 2026 17:18:54 +0800
Message-ID: <20261231091854.16108-1-icheng@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR04CA0025.apcprd04.prod.outlook.com
 (2603:1096:4:28a::37) To IA3PR12MB899783.namprd12.prod.outlook.com
 (2603:10b6:208:621::11)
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
X-MS-TrafficTypeDiagnostic: IA3PR12MB899783:EE_|DM6PR12MB4281:EE_
X-MS-Office365-Filtering-Correlation-Id: a7dad634-2abf-4e28-4625-08df671f3a4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|5023799004|56012099006|6133799003|3023799007|18002099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GiOdrq+sBhJGrjCg96uQuBwa+rci7bJnL7jzUXx3FgBd3Cx7rNw/U7rwP9CgnzHg/q1PZFZ6hkJAHX0XeXKNbK0TUhkxxSe7rvRJSJdv8rNGtGfxN9PvwmJy718cG//CxkKkp4Y0SmtNTUIpqQzFKsR+QBITKPbSL/DHD2+Mjdtk2RhWLYQm0tsPcQMVOqMhiZ9ccceUZL1aCmQM6zu7AVqy2A3HpIyZonaKQncMSHf13WWzCDTBnWJi420srRBH+ciJAEH4SNYOSA++BQbJzVP8Z5K06PZ5gApWxsgP45E/d4J80OySBcIXVU/LqDOe/sJlbo+DwRxnqYWwPDhBWjMO6c33JuYc6+d9r7ZwgisKUoI/pwr/s/kG1+3ojKhV7t1K5xI5GrOWBbV7GEuMhG2TahT2JZbw2Oe9pOc8a1lYC3TM97cEyudsrxD8/5fBXmju6E8kBOUTfyM8ZevvqVouTIWG4BaRdq2r+Bs5xdpUlY8eRPBw742favzzYUfzGf92rinyxpj8k92cRT0lHzUpp8xXyre0dyN3s1YEXISCPDHgDI6HKTjbLt29fvNhbwWE1rrrA4jJH5DcrRz/fuu59mnHlfYk/Nl/IAwmizjvJi/l2+5x7Q1utSwh95NV4Vagi93Eq6rqXFkwYRbH0eppTVrlLg2MaWNorEEvhtk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB899783.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dbwqMLu4BfjoIdg3au8DiZX9Znm02JdhaKyrujPHW0nMvgrTJPo5ASAb4DdK?=
 =?us-ascii?Q?ju3UnSyQjZIMY1ZM+NYusbZBQP30gh30aQrDAoBlNyFi/TmixZQWi5Wnvjr2?=
 =?us-ascii?Q?LxDKdrgsTkjDngjC7WEzdp8YCVh8qUxXlDt6zvI17Ap9mEYo586Le0P6LZZS?=
 =?us-ascii?Q?aecOVuwn950brC5jRKgARrRcY8zt6LwpQcYR4Llp4iuPgtgNZlu6fTHgNxW7?=
 =?us-ascii?Q?2KIibxDQny3bsXIHhxuc3jRGWifgeHJCD9zA+NCJSkG+22Hhmi+Rw8F0HM9N?=
 =?us-ascii?Q?PT0Q5zVXJXeXZePp8Y+b3do6ZhswQcsdqEaecy60bXhU7mHhRRKmkEwFb3Uw?=
 =?us-ascii?Q?gXWcuRjSz4KsZSxXgDc8/9o7lpkVCge30O3cttksSZ1AISos5/EH6/NBvEtI?=
 =?us-ascii?Q?3zCfiUKnNL5bmI+864keYbpSil5sLUJuhrfxADJdLLs7TvMBearlKf1upcX4?=
 =?us-ascii?Q?lTq6BgiBEuHOfGADFfnaIm6dpR8GjYRdj9qt5GssnYfL97yL4pWBdTfQ1ABa?=
 =?us-ascii?Q?80jFmxmsZ2SugaScFqFyancedzAkWJsAIMMMMH7oQJhXyf5UzeCcsqTGkOei?=
 =?us-ascii?Q?m2DKWPftIKyDbqsr6aMG4gCrFq+k1wBtqDM78kIQnQ0YiyEtbnRGFpterjRT?=
 =?us-ascii?Q?GhnhI1pxzDwqOb+iruaj0rceBlI1vw1bwWP0wIKrk1IBILwTKPnrX2LoLkIS?=
 =?us-ascii?Q?9eypzW7RpEKhNpAho4ZqMrHTRt4LK7cb7kcKu/OCQgVteT3YFWZSDkgt57xH?=
 =?us-ascii?Q?VTYYjNeAq+LcJ2bRFB3I6Wxdco65kuSgEcMn3xj6Ptf5vB1cWfm1f4+06R5/?=
 =?us-ascii?Q?VQguvOTUteonUrfdb0Z3VTfR5SvPdEQV89MelzFp5bAfpcxProQPCYDwsjgR?=
 =?us-ascii?Q?/uf4w5/GSXetmRXmy/drVs3dtEJE7Ud6jLp5aILMDr6yc3gQ7/nsC3S/bJb6?=
 =?us-ascii?Q?te32tHMqSgpynkkmY3erxq2seoudt6f6y3t6tEROdLY7plFWajUrjkV7M9EV?=
 =?us-ascii?Q?c8F/1SNBNwE9CTz3Oo2Lg3GDtP9AvmynqscNQ+nmoF7d7QPmEBrjfpPXZUTY?=
 =?us-ascii?Q?FVzPPeyApgF3MZVB8x+ofxp8k5SzfIEpB4Z/zrsIIBU1uDk6Im0sEwM2jdkY?=
 =?us-ascii?Q?4gLi+jg8NZxNRUC3h9HiWG1zoDMaSj1F6LvlhF4WcxbtByE2/bX4dIBxs7/z?=
 =?us-ascii?Q?sXxb5xc5+diTvPZNiPMabklfftQLJonEcUCW4mMU9J93Nt0LGHf4XGz1tGaY?=
 =?us-ascii?Q?zksQR4+dKoZqLK6NT0w6M7S6H5+ROg9L6rMTP9Iingn/lRs7+mDfDQszP0nQ?=
 =?us-ascii?Q?A+i8cQoqaPcV/bC8yHk+zTtJucZGJkoMuSCDybxYa4KirFdWUSfmQfa37P7C?=
 =?us-ascii?Q?um/QDvB1rPBVZHS+eG2XhRJCYgCAoyBIOSqZJGChULYhCstK4bHRLQCPdtiC?=
 =?us-ascii?Q?yqsYpkxl1+sQ9yFgkOsY+Scky4O1DJ+AHfqJ+hbXvdRHL0O8Fj9baHdYGyZU?=
 =?us-ascii?Q?1Kdkx1dXmLbebExXKpnD/bZH/0KfKB/YsG+Y+p8MEc8yl/3rzwq5DQq9bjas?=
 =?us-ascii?Q?B2w6uqSCRA3tZtUptRasaFA98nfRHLOYpYJPjJ1NC+TuuYohSCMWsxO6n2uv?=
 =?us-ascii?Q?TNYhXJUQBzhV3HMyYMlK377xQtiPQLjLq2zQbxechKyjgy/AkcIVyTJCBz8G?=
 =?us-ascii?Q?2JQRx7HSkZAo+rXlRiDuTuX1XShuSwHqhl4wlL+a+oaWXvImIINqPBfpLQpK?=
 =?us-ascii?Q?JyQ5eRF3aA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7dad634-2abf-4e28-4625-08df671f3a4e
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB899783.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 09:19:53.2625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lM5eUXPvHyuX7Qb6mWjk17D9IJOpI6md2MiBi7Ybvs9ayUc+mSCrYojfrAi7oj+QLbeuiuWeXc0u8zG3BwY/6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4281

This is the case where normal cgroup teardown won't trigger, but bdi
unregistration can.

In the fallback path of bdi_split_work_to_wbs(), if all the wbs is going
to be release in list order in wb_list, list_del_rcu() remove the current
wb while leaving its ->next pointer unchanged, which is a guarantee of
RCU, but subsequently the next wb is freed while RCU is dropped,
resuming iteration will result in use-after-free. This could happen when
bdi's backing device is physically removed and forced all the wbs to be
removed.

Check WB_registered bit to make sure whether it's safe to perform the
iteration, wb_shutdown() clears the bit before unlinking wb.

Reproduce by removing a null_blk disk during syncfs() [1]. The error
message is in the following:
  BUG: KASAN: slab-use-after-free in bdi_split_work_to_wbs+0x540/0x700
   bdi_split_work_to_wbs+0x540/0x700
   __writeback_inodes_sb_nr+0x1d8/0x238
   writeback_inodes_sb+0x7c/0xa8
   sync_filesystem+0xa0/0x238
   __arm64_sys_syncfs+0xc8/0x1a8

Fixes: e8cb72b322cf ("bdi: Unify bdi->wb_list handling for root wb_writeback")
Fixes: 5318ce7d4686 ("bdi: Shutdown writeback on all cgwbs in cgwb_bdi_destroy()")
Signed-off-by: Richard Cheng <icheng@nvidia.com>
---
[1]:

Reproducer, run as root in a throwaway VM (4 CPUs, 4G). It loads one CPU
with a real-time task and changes global settings, so do not run it on a
real machine.

Config:   KASAN, FAULT_INJECTION, FAILSLAB, FAULT_INJECTION_DEBUG_FS,
          CGROUPS, MEMCG, BLK_CGROUP, CGROUP_WRITEBACK, CONFIGFS_FS,
          BLK_DEV_NULL_BLK, EXT2_FS (all =y)
Cmdline:  null_blk.nr_devices=0
Build:    gcc -O2 -static -o /repro repro.c
Run:      sh repro.sh  (right after boot, with /proc, /sys, /dev, debugfs
          and an empty /tmp mounted, but no cgroup2 or configfs yet)

==== repro.sh ====
N=/sys/kernel/config/nullb/d0
F=/sys/kernel/debug/failslab
die() { echo "setup: $*"; exit 1; }
waitfor() { i=0; while [ ! -e $1 ]; do i=$((i+1)); [ $i -gt 600 ] && die "no $1"; sleep 0.1; done; }
taskset -p 3 $$ >/dev/null || die taskset
echo 3 > /sys/devices/virtual/workqueue/cpumask || die wq cpumask
echo -1 > /proc/sys/kernel/sched_rt_runtime_us
echo 0 > /sys/kernel/debug/sched/fair_server/cpu3/runtime || die fair server
mkdir -p /mnt /cg
mount -t configfs none /sys/kernel/config || die configfs
mount -t cgroup2 none /cg || die cgroup2
echo "+memory +io" > /cg/cgroup.subtree_control || die controllers
mkdir /cg/a
echo 0 > /proc/sys/vm/dirty_writeback_centisecs
mkdir $N || die nullb
echo 128 > $N/size; echo 1 > $N/memory_backed
echo 4 > $N/submit_queues       # one per CPU: no request is dispatched on CPU 3 for the others
echo 1 > $N/power || die power
D=/dev/$(ls /sys/block | grep -E '^(nullb|d0)' | head -1)
[ -b $D ] || die "no disk"
mke2fs -F $D >/dev/null 2>&1 || die mke2fs
mount -t ext2 $D /mnt || die mount
W=/sys/kernel/debug/bdi/$(cat /sys/block/${D#/dev/}/dev)/wb_stats
for f in fa fr; do dd if=/dev/zero of=/mnt/$f bs=64k count=256 2>/dev/null || die create $f; done
sync; echo 3 > /proc/sys/vm/drop_caches
sh -c "echo \$\$ > /cg/a/cgroup.procs; dd if=/dev/zero of=/mnt/fa bs=4k count=64 conv=notrunc 2>/dev/null" || die dirty fa
sync; echo 3 > /proc/sys/vm/drop_caches
echo "wbs of the disk with fa evicted: $(grep -c WbCgIno $W)"
[ "$(grep -c WbCgIno $W)" -ge 2 ] || die "cgroup a has no wb"
dd if=/dev/zero of=/mnt/fr bs=64k count=256 conv=notrunc 2>/dev/null || die dirty fr
echo Y > $F/task-filter; echo Y > $F/ignore-gfp-wait; echo 1 > $F/verbose; echo -1 > $F/times; echo 100 > $F/probability
/repro /mnt &
S=$!
waitfor /tmp/sync-ready; waitfor /tmp/hog-ready
echo 1 > /proc/sys/vm/drop_caches       # empty the per-CPU page lists of CPU 3 while it can still run workers
touch /tmp/go
waitfor /tmp/held
echo "removing the disk"
echo 0 > $N/power
echo "disk removed: $(ls /sys/block | grep -c -E '^(nullb|d0)') left"
touch /tmp/removed
wait $S
sleep 1
echo finished

==== repro.c ====
/*
 * syncfs() on argv[1] on CPU 3, with this task marked for fault injection. No kernel delay is
 * used: as soon as syncfs() waits in the synchronous fallback, a SCHED_FIFO task moves to CPU 3
 * and keeps it busy until the disk is gone, so syncfs() cannot continue before that.
 */
static void die(const char *w) { printf("setup: %s: %s\n", w, strerror(errno)); exit(1); }
static void cpu(int c) { cpu_set_t s; CPU_ZERO(&s); CPU_SET(c, &s); if (sched_setaffinity(0, sizeof(s), &s)) die("affinity"); }
static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec / 1e9; }
static int in_fallback(int stack)       /* is the syncing task inside the wait of the fallback? */
{
        char b[4096]; ssize_t n = pread(stack, b, sizeof(b) - 1, 0);
        if (n <= 0) return 0;
        b[n] = 0;
        return strstr(b, "wb_wait_for_completion") && strstr(b, "bdi_split_work_to_wbs");
}
static volatile struct { int held, removed; } *shm;
static void helper(void)        /* files for the shell; the real-time task must not sleep on a file system lock */
{
        int told = 0;
        for (;;) {
                if (shm->held && !told) { close(open("/tmp/held", O_CREAT | O_WRONLY, 0600)); told = 1; }
                if (!access("/tmp/removed", F_OK)) { shm->removed = 1; _exit(0); }
                usleep(10000);
        }
}
static void hog(pid_t sync, int out)
{
        struct sched_param p = { .sched_priority = 50 };
        int stack, held, gone = 0, still = 0; char name[64]; double end;
        snprintf(name, sizeof(name), "/proc/%d/stack", sync);
        stack = open(name, O_RDONLY); if (stack < 0) die(name);
        if (mlockall(MCL_CURRENT | MCL_FUTURE)) die("mlockall");
        cpu(2);
        if (sched_setscheduler(0, SCHED_FIFO, &p)) die("SCHED_FIFO");
        close(open("/tmp/hog-ready", O_CREAT | O_WRONLY, 0600));
        for (end = now() + 60; !in_fallback(stack) && now() < end;) ;
        cpu(3);                         /* from here on, the syncing task cannot run */
        held = in_fallback(stack);
        shm->held = 1;
        for (end = now() + 100; held && now() < end && !(gone = shm->removed);) ;
        for (end = now() + 3; gone && now() < end;) ;
        still = in_fallback(stack);
        cpu(2);                         /* let it continue */
        dprintf(out, "held %d, removed %d, still held after that %d\n", held, gone, still);
        if (held && gone && still)
                dprintf(out, "HIT the disk is gone while syncfs has not yet returned from wb_wait_for_completion() in bdi_split_work_to_wbs()\n");
        _exit(0);
}
int main(int argc, char **argv)
{
        int fd = open(argv[1], O_RDONLY), f = open("/proc/self/make-it-fail", O_WRONLY), r; pid_t h;
        if (fd < 0 || f < 0) die("open");
        setvbuf(stdout, NULL, _IONBF, 0);
        prctl(PR_SET_NAME, "krsync");
        shm = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED | MAP_ANONYMOUS, -1, 0);
        if (shm == MAP_FAILED) die("mmap");
        shm->held = shm->removed = 0;
        if (!fork()) helper();
        h = fork();
        if (!h) hog(getppid(), 1);
        cpu(3);
        if (mlockall(MCL_CURRENT)) die("mlockall");
        close(open("/tmp/sync-ready", O_CREAT | O_WRONLY, 0600));
        while (access("/tmp/go", F_OK)) usleep(20000);
        if (write(f, "1", 1) != 1) die("make-it-fail");
        r = syncfs(fd);
        printf("syncfs returned %d (%s)\n", r, r ? strerror(errno) : "ok");
        waitpid(h, NULL, 0);
        return 0;
}

Best regards,
Richard Cheng.
---
 fs/fs-writeback.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index e94a4f894343..15979d34131d 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -1199,6 +1199,14 @@ static void bdi_split_work_to_wbs(struct backing_dev_info *bdi,
 	might_sleep();
 restart:
 	rcu_read_lock();
+	/*
+	 * bdi_unregister() takes even pinned wbs off @bdi->wb_list.  The next
+	 * pointer of @last_wb is stale then and the next wb might be freed
+	 * already.  All wbs are getting shut down, so there is nothing left to
+	 * do.
+	 */
+	if (last_wb && !test_bit(WB_registered, &last_wb->state))
+		goto out_unlock;
 	list_for_each_entry_continue_rcu(wb, &bdi->wb_list, bdi_node) {
 		DEFINE_WB_COMPLETION(fallback_work_done, bdi);
 		struct wb_writeback_work fallback_work;
@@ -1232,9 +1240,9 @@ static void bdi_split_work_to_wbs(struct backing_dev_info *bdi,
 		/*
 		 * If wb_tryget fails, the wb has been shutdown, skip it.
 		 *
-		 * Pin @wb so that it stays on @bdi->wb_list.  This allows
-		 * continuing iteration from @wb after dropping and
-		 * regrabbing rcu read lock.
+		 * Pin @wb so that it stays on @bdi->wb_list unless the bdi gets
+		 * unregistered.  This allows continuing iteration from @wb
+		 * after dropping and regrabbing rcu read lock.
 		 */
 		if (!wb_tryget(wb))
 			continue;
@@ -1253,6 +1261,7 @@ static void bdi_split_work_to_wbs(struct backing_dev_info *bdi,
 		wb_wait_for_completion(&fallback_work_done, bdi);
 		goto restart;
 	}
+out_unlock:
 	rcu_read_unlock();
 
 	if (last_wb)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

