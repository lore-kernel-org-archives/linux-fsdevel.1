Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797360663;
	b=1fjxN1DWgyjemKn5LgD5rk7eXM37SBWVgEZJT1I66y0dx8+5t6EPT01zkM4xiWHHpn0Q
	 /IbCcns3Dx+jghOGplIsNZya++lorcXfa/SEwv4W9M1mMXEQvDlCEcwaQ8nVZSa22crKP
	 E4lDrlC1RqwqOExd+Ijsc5GTVCeX1WAmxVKV9h9W7YGf3ut3W/rrfIzsqPDybsnwqO5+K
	 gVewlY8r9dMVnx0+R88P5lwXsEiGjZRAw0zceMgt9Udu9UvjzJ6FK7DlUu+SZWy5S7lTg
	 3kn84Jj6nKytw7jT28fIIH0mULYzAJUWc5iL8Tx2v3KjUXJW8dTcH0xW/Mdfa3Pf2vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360663;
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
	bh=Wrpp7zjOdx4dR7Rz+/FZ10dwP3KuJaXEXWSOiOEqRFc=;
	b=o0luiVNVHZl6yhWiLxyRNOgbz3qdD90IERU8qPSBOcceRn8q3Nq5thR1T+HrsyY3ccgQ
	 wJ8BPb7mTxbQtBUaLhr0yEcQ9o2BZEt7J8F4ZUspvpnD7hltruM3Uf/LfGHEksUkgOiKq
	 BTGP9he3yyAVJ2Qjz2SXef0KvLpPFPyCyOxuZEvoWIvifSI5AxVJSBAmfR7NmdP0pUJ6y
	 bnLCMy1CtimJ/Ir3f9HfILBPBMCWBDOWZedHp8nl0dKXC9IzmfCSbld+WfZdZ4ue3EI+j
	 1VFacklmwFHwu6Ti3XqBMu5+L4ROOH95F5BoFH/E1/Vsy/BtjWW0/SSScihWa5i+n8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=21sw.us;
	spf=pass smtp.mailfrom=21sw.us;
	dkim=pass header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=CUo+Gmbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.128
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020128.outbound.protection.outlook.com [52.101.46.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3568A606A338;
	Tue, 15 Dec 2026 18:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3568A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=21sw.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=21sw.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=21sw.us header.i=@21sw.us header.a=rsa-sha256 header.s=selector1 header.b=CUo+Gmbu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a9v36OtFH+YOamPvN/bn/vum+XJ3wuN8KB+3lYkCEJnsF/pARYetaEkG36QpcPaVO6cvtYUx+bit6a/zQKDY+8nCIunstQ7HLgBPXI3tHMtwn+0CjVnHss3d2AGQddJB39vskZNIirCOnR0+B9EoZCY0EUa18H2DSDJw/fFmo1Q0o1q8J2+a9NWapjZMGlbvDLTZNwBoh6cBcbDlcy02Zmzp1CuKQB3L+EOSuhd3/z/IowkUpCdmIiqwtflRux3rVG+n52vmuxYVzv3mb4Fw9ktBH/HUY4P+5xJB6mO/2ut3i6LVWHx6Wn7eJ3boJ1J98XPX2kz72ghxX4veR8J6Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wrpp7zjOdx4dR7Rz+/FZ10dwP3KuJaXEXWSOiOEqRFc=;
 b=H/87VsBBMQgImYBFEW6eLAwXTiIiIY3lEOpjF6R5tJce7VEW2yo6qdRY16mkpZbGquGyiX1vZx8IEoe3iw6vcUgjAwaG+8rxDdMJOmAJZpwyibbD/mNBBEVkp2camsNvZzrxK3ZLOlGppi33lA9Sfpv939jy+TC1F6T+HHO3u9SxHSPCMq9p/Biw4hiXpdHvYon3bAgCHenHwOTKNZmbma2kQxx6h+Bsmn3/wLyAY2M/hc2nrw2sYm/Zqbe/c3gKZ+PW0DYV8Dc5QwPl3x09y44n7geSa0uy0r311TJXtzp1WOPNce/jGrjJxLQEGaEePI1Rx8xegy9iQzYxa1qpTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=21sw.us; dmarc=pass action=none header.from=21sw.us; dkim=pass
 header.d=21sw.us; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=21sw.us; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wrpp7zjOdx4dR7Rz+/FZ10dwP3KuJaXEXWSOiOEqRFc=;
 b=CUo+Gmbu/32nDGvn04mtnsZPB7RbN77BDhh7Z1+bgr4xpsCPeQCxLSBev1vxLyxwmatLE8hGrYDDL0izdBhbdJFwVpgSq0urnv/hoynAIcSFGPWzU97YIPxq+Dl+vYnmjRcrh+37VRNhDK/QpA0bhYasLtoTIODijWGxXA3/WKQpOe0XsvGNETjodG8FPZ0KXlX2rNC3kRoordxfS6tOZ6sjNifJZp62QIBmtG0ER5Ap1/5/uzxnXcrIYj3/ddVW/kGHl0Z0I4o0TpGNBThA2pqtJ28P1TQmgjWR0IxsM70jrWTU5L/F+0HSLwsmtE19FBUFVR/R2VbLLjGeCn+1AA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=21sw.us;
Received: from SA1PR22MB4335.namprd22.prod.outlook.com (2603:10b6:806:386::16)
 by IA2PR22MB5612.namprd22.prod.outlook.com (2603:10b6:208:4b8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 18:51:01 +0000
Received: from SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13]) by SA1PR22MB4335.namprd22.prod.outlook.com
 ([fe80::6342:9aa2:333e:ce13%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:51:00 +0000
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
Subject: [PATCH 6.12.y v2 2/2] fs: avoid repeated scans in evict_inodes()
Date: Tue, 15 Dec 2026 10:50:49 -0800
Message-ID: <20261215185050.4064372-3-jday@21sw.us>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215185050.4064372-1-jday@21sw.us>
References: <20261215185050.4064372-1-jday@21sw.us>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: DSZP220CA0019.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:5:281::11) To SA1PR22MB4335.namprd22.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR22MB4335:EE_|IA2PR22MB5612:EE_
X-MS-Office365-Filtering-Correlation-Id: 63ebf2da-714a-4dee-b817-08df5adc5b25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|56012099006|6133799003|3023799007|261009223027099003|22082099003|80162021|18002099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261022075727099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	GfnQKfX3wNo6dRyBqHetkHpr+nS5yxbJrEy52Ym3omlskMIsN4XyDhzD8l1kZ+XRQQSZ5SgC0lYEH9AEasGRGf+YaRP/0hm0xM+PRNaUffxR5OYy4OlAwYeENMvJnitP6leLS5Fr9tElXr9lAS9ompnAeJWZ3mMHU7/2gFffCRDEbY29keKtIIf6fHA9/9CY2advclbLecueLwoJ8XeokMd1dLegdiHekfBmoeOo6kbUwKkufoNTzi0fT48QtFe3LXsbCscuYwxEs64IiwyWiGTleGSiBWJO4mrI5PUaAfvoDwS6UX22OB4odtggGKu2CbUPt/h3FqN8kbQo2ZBqy9WB+HdOwKhMcuJur8RfH1purroigX4OI6Y684obPO18ze2OvKR/vAjEk9sW7u56EehLDUZNx5bpzwy8GVI/qRbMlD4m9dib9UmdH0NY3T84NjUb+OyC2+WiDUjpM8cCCiIX+bNtosujB+Uza3lcN9BXsP0YHGrq2TZ4lxVGLCKRgj9VHJITROleH3p15Q+JF2QYcchxbcfmABgi4PZQZHuH9JJ1Ew75oVMG5Te7ph/wu9vtgyP6+zs3+QOZhPRmktB5bRVB3fz0+keJhV0zvVZxqAEfE4IB1jcz3oCwFgrfAGx5FjrviDNGqdfyMQHgWKiXT6h0pzoO7PgTEvwOVnc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR22MB4335.namprd22.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(56012099006)(6133799003)(3023799007)(261009223027099003)(22082099003)(80162021)(18002099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261022075727099003)(10067099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qHVnB1EqiZ9M5EINBjqXDYgQiZ03G57SLmOOSbg0DoujuY1+c6romNfCs08l?=
 =?us-ascii?Q?VO22/r81+KH3uOd7NWZH6mlcln6EJWmusLtp6YzfNgYxI0dMJfFQyX3IFhNO?=
 =?us-ascii?Q?zGpkrJHCd+ds4ygXz73+qjP2N8tbwNJ/pcO9SZ8CfSbbEyyzyFwKUVOkm+oB?=
 =?us-ascii?Q?C0vloFxdMZQCbITxaKHNTBPwmilJFXSGqzl4vy8TQ3Rr/LeMD0oNNtVmsH0r?=
 =?us-ascii?Q?1hxaM3BU19l+UO37zlbx1m2IgKpI7KCKGW2FnW6670vgnBD6wJ3aLRhpNbCY?=
 =?us-ascii?Q?wryJkCmQXLNsAzQIvRaANVFi82AMUssbfD5UyKyhJPV2XguAFXCgvOSITKvC?=
 =?us-ascii?Q?gjx5vOksis6/RuhHwGWtaUkj7nzV5C0z5kwdyqEEjfOPMGtiCyh6Ta+GBMaI?=
 =?us-ascii?Q?VPGp8FxiFe1hZZNEqh6lf944bf0BNI9O1CMH+rnDlpFsiNKbQWo6GgmqeMsr?=
 =?us-ascii?Q?IDVsxtY01FyuylzCfvCKCYIOeV/Ed/wEjUsCfmY1ycF3GBJ6HVSfK4KZYp3p?=
 =?us-ascii?Q?f6ndd3IEHJX1OkzAvuomlti2POA3n68IvYYSUKf2ZMz+8uIJuB3XnISEAU+v?=
 =?us-ascii?Q?Yv+q9UgZ9Bkc4CVZSxExXd82n/4Ujja62Lx6nexYN5dMDv4AvMG3GsdDCTYb?=
 =?us-ascii?Q?Pafn1/+vJMGyTuAMcym8KvhePTs1Bk2ihYmAjyA/5SRuO7icUkvGQP2bYu9l?=
 =?us-ascii?Q?xwBf9W64PKV9nAajiyEMGh0e5oDWvFYOVU9dTTkcYcpUtIdA70B+YRRrNdmZ?=
 =?us-ascii?Q?qJeumQY4DTKzYFDGnmxcyEy2BMlZ0V7MRmSOK2QB8t6akkIMk2Gu33dhzMbn?=
 =?us-ascii?Q?bMdA6TgIaEoaFa2AHv1TGYwLcpMPpOUTRzVmOCXF9+QlfTgB+Uf/3eFIztFR?=
 =?us-ascii?Q?57r757WHcZ/MrdWU1apcD8DJAGmsUQtM80CaEKCo6aCuf15tI/QEx45/o/5E?=
 =?us-ascii?Q?IAJmOcsAejfTZNOqc2sWfkcxltuu8AIRlcQCHQecy7F4gkV3cIguZc+7AaAZ?=
 =?us-ascii?Q?aXLES2+JRdF9q/LS73pklJY/1zNUuSRewmK24RuiVy8/FT/zs7V09IYWPiE6?=
 =?us-ascii?Q?BTZkxxIITYvhuRCsuVNNPMM+tc8mW3mrfacO8Rd9SXxFYfSNE2OmtPkSQ6L7?=
 =?us-ascii?Q?neGM9sKsrP7JTqtWbWJSdBU8ETyotbWq0ybMrK0BsFfYF0iE9lk2zX4WORIX?=
 =?us-ascii?Q?2g8H5VLGDlxfNsUajfdIpZI5TPHaoC4Y+ixdIzMreDYgrhzIzTgnasY291pA?=
 =?us-ascii?Q?Ag1yK644mDxBVHsrnfE6YIREAjIQ9ccC8DPC0nItvr/ua8T8YVIPxF5xdvLg?=
 =?us-ascii?Q?apHsACsRBAhZuMS3uDdNqtwJGwMov0N6dQqjNd1tMaO+YbN7gatOE3qe6jfW?=
 =?us-ascii?Q?mzzXae0hmra2jfzJPzM9j090MEV/hzJi9CW54ILpKbmYCQVfmqM1jpcMyIdS?=
 =?us-ascii?Q?OpeyNi1KuIHmmZ2WdRqNB5jdNfjP59kmL9FCNg8izG2SHk3hV7Yg8eFS3B4N?=
 =?us-ascii?Q?1EbVJy9cWWZ2TGoYNTa8F2HuGnPVYv5xkO8GAW2Shj1UwOX2JN0bEWRJgQlX?=
 =?us-ascii?Q?Bck0uwocG7HzUluP275A/tRYvPY/mMD5JVJxY5nYb8hlHMBBjqeyoPMpMd9Q?=
 =?us-ascii?Q?zYVUwiOvg6jCaf3DdXmUYmAdx49vREAgiZuU2D0BD1iwvPnlFAqyTsVm/5U0?=
 =?us-ascii?Q?gHToPe8KlEVpnD/Mug24q2Zu4TDl4M6GB+HLwf7IOZ2QSrV5?=
X-OriginatorOrg: 21sw.us
X-MS-Exchange-CrossTenant-Network-Message-Id: 63ebf2da-714a-4dee-b817-08df5adc5b25
X-MS-Exchange-CrossTenant-AuthSource: SA1PR22MB4335.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:50:58.0542
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5f4ac144-0fc5-4d2d-b796-d7cf051f555a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hHZ1ccEpJ+vbmI+Gs2UBfxxUZ0iGN8IK4iOx/6KfR3lPu8W0j4HBcyLJ0dnvfHlu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA2PR22MB5612

From: Julian Sun <sunjunchao@bytedance.com>

[ Upstream commit 7459c021874246c196f397686e100702f059b9e7 ]

We observed hung tasks when users attempted to unmount a filesystem
after its disk had been removed while still in use. During device
removal, fs_bdev_mark_dead() calls evict_inodes() while holding s_umount.

Each time evict_inodes() drops s_inode_list_lock to reschedule, it
restarts the walk from the head of s_inodes. With many referenced inodes
at the head of the list, these restarts repeatedly scan the same inodes
without reclaiming them. This can keep s_umount held for a long time,
blocking concurrent umount attempts and triggering hung-task reports.

Keep the current inode, already marked I_FREEING, out of the disposal
batch until s_inode_list_lock is reacquired. Resume the walk from this
inode and dispose of it in a later batch or at the end of the walk.

The zero-refcount and state checks under i_lock allow this walker to
claim the inode by setting I_FREEING and removing it from the LRU.
Other reclaimers skip the inode, leaving this walker responsible for
eviction. Only evict() removes it from s_inodes, so keeping it out of
the disposal batch ensures that it remains on the list while the lock
is dropped. After reacquiring the lock, reading its current next pointer
accounts for concurrent removal of following inodes.

The existing inode lifetime rules prohibit acquiring a reference to an
inode marked I_FREEING or I_WILL_FREE. __iget() requires its caller to
hold i_lock and establish that taking a reference is valid. Inode lookup
and igrab() check these flags under i_lock when acquiring a reference
from zero. ihold() requires an existing reference, which would keep
i_count nonzero and prevent this walker from claiming the inode. These
rules already allow iput_final() and the inode shrinker to release
i_lock after setting I_FREEING and before eviction completes.

A temporary __iget() reference would also keep the inode on the list,
but its release must preserve last-reference handling. Another user can
acquire a reference, update lazy timestamps and drop its reference while
the pin is held. If the pin becomes the last reference, dropping it with
atomic_dec_and_test() and evicting directly bypasses iput()'s lazytime
handling and can lose those timestamp updates.

Releasing the pin with iput() preserves that handling, but does not
guarantee eviction. fs_bdev_mark_dead() runs with SB_ACTIVE set, so iput()
may retain the inode in cache, whereas evict_inodes() must evict eligible
zero-reference inodes. The inode may also have been freed when iput()
returns, so the walker cannot then use it to force eviction. Using
I_FREEING preserves the existing eviction behavior without introducing
an additional last-reference transition.

The xfstests auto group passed on ext4 and XFS with known unrelated
failures excluded. No new issues were observed, and the previously
reproducible hung task no longer occurs with this patch.

Fixes: ac05fbb40062 ("inode: don't softlockup when evicting inodes")
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
Link: https://patch.msgid.link/20260915044912.3183440-1-sunjunchao@bytedance.com
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: John Day <jday@21sw.us>
---
v2: Added "Signed-off-by"
v1: https://lore.kernel.org/stable/20261215183406.4039478-3-jday@21sw.us/

Notes:
    Backport to 6.12.y of upstream commit 7459c0218742 (mainline since v7.3-rc5).
    It fixes CVE-2026-98924.
    The upstream commit applies without changes.
    6.18.y: has it since v6.18.55.
    Compile-tested on arm64. Not runtime-tested.

 fs/inode.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/inode.c b/fs/inode.c
index 79f5f39a6ec2..2310ba055b52 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -786,7 +786,6 @@ void evict_inodes(struct super_block *sb)
 	struct inode *inode;
 	LIST_HEAD(dispose);
 
-again:
 	spin_lock(&sb->s_inode_list_lock);
 	list_for_each_entry(inode, &sb->s_inodes, i_sb_list) {
 		if (atomic_read(&inode->i_count))
@@ -805,19 +804,19 @@ void evict_inodes(struct super_block *sb)
 		inode->i_state |= I_FREEING;
 		inode_lru_list_del(inode);
 		spin_unlock(&inode->i_lock);
-		list_add(&inode->i_lru, &dispose);
 
 		/*
-		 * We can have a ton of inodes to evict at unmount time given
-		 * enough memory, check to see if we need to go to sleep for a
-		 * bit so we don't livelock.
+		 * Keep this inode out of dispose so it stays on s_inodes while
+		 * the list lock is dropped. I_FREEING prevents new references
+		 * and leaves eviction to us, so we can resume the walk from it.
 		 */
 		if (need_resched()) {
 			spin_unlock(&sb->s_inode_list_lock);
 			cond_resched();
 			dispose_list(&dispose);
-			goto again;
+			spin_lock(&sb->s_inode_list_lock);
 		}
+		list_add(&inode->i_lru, &dispose);
 	}
 	spin_unlock(&sb->s_inode_list_lock);
 
