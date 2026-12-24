Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113844;
	b=ZjhskRacJqi3WhcY+qtcodYdfU9TASdnG30BldnxuK9LuodO+pvbw//LghHrNaU68pYB
	 fDW1N3XpdW9MSyS5Z0zcYjVoj8iTXNfb6JG122k+dffylK5T4iiGFuyJjbAMhWO+Y5jJA
	 BMfIl5Ep6yNevr8q2rCcAKPDSFKYdU2LtYauas4tiOmRs03YfbpBGKpAQIG1ExQKJ3r8O
	 Lmz1ZDhZdcOJe4I++n1c/bqFVMGeQgp5wTOLCo7XyQDMKXRahQWDdXPf/ONRFDk9gclrV
	 QVJz67S9hEwHVXuclaXV4IMUNyZPsS+/VavoXF/Q/7AhnYVEPaVT85urci4qlD0d8og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113844;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pg/AfKIVT47TOwFlMAtZX8SzEOpnkylC48UreT57/Z4=;
	b=1rXpGFereUI7DDrWWN8DFgYBJVEuQoV8wvteEUBkU3jCTg3jb1FQU2NPufGAk/4ShGH3
	 SK35yvSAWJjQDw7GUezLycpmTVPZjf9JuusnKFkDVPUj6C00Dc1Gb8Fv0AqhSn0zo0o90
	 AN31ifKBGE1EeF3gOhSofshPriiBX1qMTjgKSjPY/+V1UHZ7oyYpOK9qCfXLXPnTKGmiK
	 8kUTaGyA3ZpAfotvuzGn0mdfQwfctwiVFXQKfpMn0pj2m8O6suB59QxG/HQdZc/J4M3bn
	 NyHXmGppqaykba39FnfyslsyrHq208NTwOzoaHmD9qxZexBb94KKiHwAN3YBtGBBdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=aSYFoltl;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52759606A31F;
	Thu, 24 Dec 2026 12:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52759606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=aSYFoltl
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 73748C9358; Thu, 24 Dec 2026 21:04:02 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798113842;
	bh=/HxmGcZxrtHGRX7d2PxUEpV6QJTHC5ykBgMFASufVEc=;
	h=From:To:Cc:Subject:Date:From;
	b=aSYFoltlPS1161nNSwLH5w61srgjo13GnPZP0z5/bHXvxBUE9NHhLHiFPPwvfQwUs
	 Z5fOHKj02Igu8TBTv6FsaELga+noMdRKi8iVix36+dMj4xedb+OwRytEv8XgUF/Rzw
	 xFNYvb1r+BZD1u16iciuQo4UsE45ihEEnsT2xFYLHYFjl7GBS+U4g9v0dgZTEJk4Ur
	 71w5+axBEwGtO8slTS9M9YTwhXdp+nxz/YQgMJJUPVlyZzfhrmmhg7fHDHAU+8PVjN
	 8sgDm09RURE8Qc4Sie1xSyQ8Ic1uo77gUNE+ivPA5hiQnFD6J6EU3jzdSBtj/qI99e
	 yiJEOiTarDPEw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH] fs/ntfs3: write the index root when an entry is replaced in it
Message-ID: <20261224-ntfs3-index-root-dirty-1@snowrabbit.org>
Date: Thu, 24 Dec 2026 21:00:15 +0900
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

indx_delete_entry() replaces an entry that has a subnode with the next
entry from a leaf. In the root, the replacement goes into the room that
the old entry leaves. If both have the same size, mi_resize_attr() has
nothing to do and does not mark the MFT record dirty. The leaf is written
without the entry, but the root is not, and it still has the deleted one.

All entries of $Extend/$Reparse:$R have the same size, and that record
is seldom changed by anything else. After the symlink whose entry is in
the root is deleted, the index has an entry of a file that does not
exist, and the entry of another symlink is lost. chkdsk reports "An index
entry from index $R of file 1A is incorrect".

Mark the record dirty.

Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Creating 300 symlinks on a new volume and deleting one that has its entry
in the root shows it every time. With random symlinks, unlinks and
renames split over 40 mounts, $R was wrong at the end of 31 of them, and
of none with this patch.

chkdsk on Windows found the error on all five volumes written by the
plain kernel, and no problems on the five written with the patch. Both
kernels were ntfs3 master at 6ad211033e3e, with KASAN and lockdep on.

 fs/ntfs3/index.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index c06b367..6bfee54 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -1677,6 +1677,8 @@ static int indx_insert_into_root(struct ntfs_index *indx, struct ntfs_inode *ni,
 		hdr->total = cpu_to_le32(hdr_total + ds_root);
 		e = hdr_insert_de(indx, hdr, new_de, root_de, ctx, cmp);
 		WARN_ON(!e);
+		/* mi_resize_attr() does nothing if the size is the same. */
+		mi->dirty = true;
 		fnd_clear(fnd);
 		fnd->root_de = e;
 
-- 
2.54.0 (Apple Git-157)

