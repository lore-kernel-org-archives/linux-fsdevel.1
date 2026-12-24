Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078985;
	b=3fkhplRfqAYuL8OyXop6vifTpG8FDPRFZNR6H6JwtnZhGTouPUY3JAjNZyX/7kjw8DW9
	 WIA6kbifC9OAWrrEQZyJEvNkMtrSURk4ZJs6vH9wABl836DorLA9pCpN2yTxEGfuLUcbJ
	 2KCQhNqaZHgl8pcLVDFsTdEm4LHIuzWHgYGYE2iptzmubuJgvnS25gwYpA8gnPA7zrfJM
	 r82wimNmI1O5MyMRnx7OOdfr14QXXSOcUefSPO7kBuqjMhB6D9Vr19NN4j/99lUm3AIRC
	 Q8psfKrlkKvGZEdpOoskg75lUMJbeRc0KCORLaN1zMNJ/OHeMMxRZtGV4R+ghHJZKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
	b=Kkn6XD8qqPClfmkrjkz6IKPbjwM0OxZ2+all3BpaWAkcGkWTThHZe/PmjvihGvLUofar
	 N1Rqp2K3MT5NoBu/C2/3CZgpHX0PEWxJI2gYswFkpIV3dM8DVLy4860gFweCWLdC2/AF7
	 XArqc7HdWmEho9UTq30uvcOyo++54usHkP3XYmMcBiMaAmJf3NUHaKUt63oWP5MvlrDq2
	 OLP0ybla28kgTbLZp7aYjimBDj1KgjIiyE9hbNHVWmtuAWMDI1V0NfGwsAXeXs4Xie6oE
	 oJWTMTiTNhwSdbNjsnsa0y2xVS1LYODoDq8fyz7ykNI4U1IJyc3933YNapy598sdOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvkjcbco;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92382606A33E
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92382606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dvkjcbco
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1196375a91.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 18:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078985; x=1798683785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=Dvkjcbco2d+ndKelwlLVRR2JSsniw/OeCliUOgOp/amqYAceJVjXNHuEfe+krMX70/
         CINcKzPgOK6De+jTW/2TRcFLSInEGIJKddMvAcLPZWDR4XSJW0J/g3O/yAehfnC18n7n
         5bBjpCAdiVr440QRGttvxCmiNBcMhyXD32odYNb6+1+irPj+i+0L0XTLSs/6kFkut7sn
         mK+n0565t15XF7ZrBLa9CLiENYSbrCIen7S8DLMBK2Cqz26UI4us0aB9XaxNbcQdCZaG
         gIAWK+sMJ4mxMn+o3lmq6g0hw7dIJBxrdnn+8isoDyvm8XX4HDBlR+kaJlZIaQ3NdZWu
         f/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078985; x=1798683785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thVddmiXFyMSoU9RIbcO2Yd4YAeKpO9bDnv/aLr/M2M=;
        b=OTAfUtONTu1+kFP7Dd3fZkd2fIP4II97E6GfN8I8axYOE7f4K9gYOhDbGtYPECyARy
         AYwGP0CG2lnupg968gkYjMQAU6CSYabeODGDnEn+zDkfWlVuqhWH1x3PqrkaVYep0O7p
         oCjXXzcZqfNb/d4ZFMF5sU1W0rJQFQvmgCrHMRLA2kYYS+nTrDkffr6+ggceHYZcTrJM
         yrB08hZHoq5GKX43kFOJyzPr7nbkQXqqHWCugUfmX5zGvfPj5Ssx8CYfMi1tzpgUYZBp
         5KJjvKezmmqW6Tb/5c7A6hDcr5aJOF+pX4HD5sPEad04nTzD1XszCQslouyQ4CkRFLBK
         P/Kg==
X-Forwarded-Encrypted: i=1; AL+hErFfpMqUVCkRfBsHAtrRkEVyAPuLgQMNcdbt1It490bMovzZVGDnvwI2RoBPROanHFBhMSlRJzkoITjrnN0C@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ0Jb8Dyr8Qfeby8n8Id2PR4XIcIc0Y9kafUs22EcZbRUXaSjL
	9/sWN1lc2GgwdmTQ905wZHO5PqV/fQDQWfFJR98M3vBMd+NNZ42/HQlm
X-Gm-Gg: AZFdTZcX+abL2G/wbm4/+ixfhANo7vJ8Z3ifklQihCkTOGIboH4LvoXX5KIuKxVys7h
	MNwl7xERoZfl7eMXiLK30Xt1lqmzEJwG1ksEX7TnecjztKDUJHm8N1l9Y9BrvvMuOvQcF5YVeMx
	bq4ZAHMPgtzYXIi/zd/jWv7VQe4UI24aAC3PCZ0pzEQGgszp/gcYs/8E7DmSxYuKHIPnnh0OCI0
	5VHt9m9onsn/BFfY/LCri8JsHEeK3nEjAnewlq9KReIjZHh7M7VQcBhMm8rnJN/tMHVGhrLxSf8
	GcXWRKDJmAdMg25gpL0jOslC/PB0rtZISuEIPYhbssYsqNSywYLjSUlttFlaBFpb1K/U0bJTofG
	MxxmnCf4zY0q5Fm6MN2gY2pcYQZ6uzErZP0Wde+ca83eVYjX9MD2mau/5LLQy00WlkRXGlmBmyR
	24QEZ+g1w2BLCC8yxhAzw4yNQwpjOKxXNb/J70cNtePaI3Ska7tuWw1LDJzicguvNx300ZQeE7f
	uQ2vacNNk+A8w7ENpp5jzHPPwVvsjKXsFQYkzkBswh/yfOzjeD7Dv0XTO8vgAArmJBNKCO64Jfa
	oI5AQ8TzN0u7Tft6WVmXJoOwmPEpn9YeDW1DEftIEwtgdlCRMen/NNh9G1f2R7I0HqBpujSzmwh
	mduu3fUXq
X-Received: by 2002:a17:90b:1847:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3bbbb5bf959mr6143015a91.51.1798078984919;
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
Received: from localhost.localdomain ([14.22.11.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm24954315a91.15.2026.12.23.18.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:23:04 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>,
	Pavel Zun <pavel.zun@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 3/4] fs/ntfs3: replenish depleted MFT reservation zones
Date: Thu, 24 Dec 2026 10:22:41 +0800
Message-ID: <b11b4c8b3e35bad544f247addc7a547d70027c39.1798077277.git.zyhengzhang@tencent.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <cover.1798077277.git.zyhengzhang@tencent.com>
References: <cover.1798077277.git.zyhengzhang@tencent.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ziheng Zhang <zyhengzhang@tencent.com>

Building on the preceding patch, nested ntfs_look_free_mft(...,
mft=true, ...) calls now return -ENOSPC instead of deadlocking when the
MFT reservation zone is exhausted and no other free MFT record exists.
Keeping the reservation zone stocked before the MFT bitmap fills up
helps avoid spurious -ENOSPC failures during ntfs_extend_mft().

A single ntfs_extend_mft() can allocate multiple MFT subrecords (e.g.
$MFT::$DATA, $MFT::$BITMAP, and an attribute list expansion).  However,
deleting any lower-numbered file shrinks the reservation zone to a
single record via ntfs_mark_rec_free() -> wnd_zone_set(wnd, rno, 1), and
a prior ntfs_extend_mft() can also leave the zone with 0 or 1 records.

Attempt to replenish a depleted MFT reservation zone in two places on
the ordinary (!mft) allocation path:

1. On entry to ntfs_look_free_mft(), when zlen == 1, search for 4
   contiguous free records via wnd_find(wnd, 4, MFT_REC_FREE,
   BITMAP_FIND_FULL, &zbit) and jump to reserve_mft:.
   - The target of 4 matches the existing reserve_mft: policy (which
     continues to reserve MFT_REC_USER - MFT_REC_FREE = 8 records when
     zbit == MFT_REC_FREE).
   - Replenishment is restricted to zlen <= 1 so larger low-numbered
     zones (2 or 3 records) are not unnecessarily relocated toward the
     tail of the MFT when wnd_find() falls back to the largest free
     extent.  Relocating a depleted 1-record zone to a higher free
     extent within the current bitmap remains safe for $MFT::$DATA
     bootstrapping (vbo > (u64)rno << sbi->record_bits in
     ni_ins_attr_ext()), because any record rno < wnd->nbits reserved
     before the next ntfs_extend_mft() satisfies
     ((u64)rno << sbi->record_bits) < old_alloc <= vbo for the new
     $MFT::$DATA extent.
   - If 4 contiguous free records are not available (e.g. on a heavily
     fragmented bitmap), the existing 1-record reservation zone is left
     untouched and allocation proceeds normally.

2. Right after ntfs_extend_mft() succeeds in the found: loop, if
   wnd_zone_len(wnd) <= 1 and the extension added at least 2 records
   (wnd->nbits > mft_total + 1), reserve up to 4 newly added MFT records
   starting at mft_total, leaving at least one new record outside the
   zone so the enclosing loop can satisfy the caller's allocation
   without extending again.

Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/ntfs3/fsntfs.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/fsntfs.c b/fs/ntfs3/fsntfs.c
index 827f0ad517bd..b1d4e18f5f9c 100644
--- a/fs/ntfs3/fsntfs.c
+++ b/fs/ntfs3/fsntfs.c
@@ -613,8 +613,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 			zbit = wnd_zone_bit(wnd);
 			*rno = zbit;
 			wnd_zone_set(wnd, zbit + 1, zlen - 1);
+			goto found;
 		}
-		goto found;
+		if (zlen > 1)
+			goto found;
+		/*
+		 * A single-record zone (e.g. after ntfs_mark_rec_free() or a
+		 * previous ntfs_extend_mft()) cannot satisfy a multi-subrecord
+		 * MFT expansion.  Try to replenish to 4 contiguous records
+		 * without relocating larger low-numbered zones.
+		 */
+		if (!wnd_find(wnd, 4, MFT_REC_FREE, BITMAP_FIND_FULL, &zbit))
+			goto found;
+		goto reserve_mft;
 	}
 
 	/* No MFT zone. Find the nearest to '0' free MFT. */
@@ -753,9 +764,19 @@ int ntfs_look_free_mft(struct ntfs_sb_info *sbi, CLST *rno, bool mft,
 				break;
 			}
 
+			mft_total = wnd->nbits;
 			err = ntfs_extend_mft(sbi);
 			if (err)
 				goto out;
+
+			if (wnd_zone_len(wnd) <= 1 &&
+			    wnd->nbits > mft_total + 1) {
+				size_t n = min_t(size_t, 4,
+						 wnd->nbits - mft_total - 1);
+
+				if (n > wnd_zone_len(wnd))
+					wnd_zone_set(wnd, mft_total, n);
+			}
 		}
 	}
 
-- 
2.43.7

