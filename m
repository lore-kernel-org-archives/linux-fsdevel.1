Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951214;
	b=Mb/x2tJYdSVrFB6fOnNhlmWrt/yrCA9WAwwQseC+4+yh9xE//FxRQ8UQvhb6VDBBbFsJ
	 GPQHtxMSroBLxbr57w6ffd82pl5Il5rg9op8UGSqwkO5rVN4mxFkVT1S3Oua59tYlp6sl
	 Tn99ZvhayOS9SoaKqp44bGiFFxTbkKPo2ATuZNHsXgAADJRPGPslX2WoVA8Z5fuG6InzQ
	 Ag4XMWEEarfadRQgAyJJeTnSRMwexvs+Of4LLUjYi1bM9X56vZIdsxHVjEg5nOT0jUDG/
	 9czfu9OE1LjEwZ4LcP5h9MtoWZ6qMQFo0z+0lVcHj04qKEC1N2yOQCGZZiFWxMPqmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
	b=tA9nuqeDudCPYaBSHhuNn5NeVyq9fWTydLhMMCJEMEqoIwIcPAozTe4N8bEEdhbUC0yX
	 +ocDrktLH5uAUA0hyRkfuoHhsPkOoU9IhO9uM1Ft1PGAXbnBj5KuKnndMzay4vmBsl7oW
	 xnxdnJeeSx47B+Ro1oedRVm4LNE9PdY/eqwCILoi5FwWqIbeiY1Z9vperL9IGQ9rgSfIl
	 1TBw9V/hJEBrQNEhFt57Pch2FGr51n1Fqt+9Hm69qm5j9J7y7BJtdqWMS0HgV32lTMda6
	 YcbrDQAK/oOYQbwb6nl/SXce8RW1fEP9B1opWPajyf8zZX37orHughVOUgxGIPhIWfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4393B606A33F
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4393B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b51389f58cso4165667b3.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951213; x=1797556013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=hRYfkX5yRIrqraniP49UL0F31AynMXU0CHWryavNofsXHk4Nc9WwYMywMmPbB7FSxF
         k5pYWzAgYW8MS/+h3R8AyrVgrXb6Rbg9GzQkUKGIvbyzgtSgmYR1wJ5K7dqGWM5Ic+vx
         I6IIiWWLqkPa5BzbIduh3iQsoW/kzvxE9uy7Y03lauOcNrPbN/z6Ti9uulBf9E4GsvhB
         Ke7gFJMmsNrkrcwLxJuz6prhsq894cSsjmY+eBNE4nvDM354m91dc12Bzi4VnXfhYjP0
         RBqKNgNNAYdK/d+MhPwtuv6aEzc68FYgIEWThIzVqq61J5BfFgi2RTmHdumYQudRuDYc
         lLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951213; x=1797556013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=zlotPaC1+mMh+lbSiUhzULvdoJDy/U8wVOXhABJ8ZLBTbQRAQBFYcolYl4EPzsDPlf
         WLORWhw+5iY1HQbC3d6ctMjZPewOAC/wdCI4LmU+Eu2RvDRtL2hjySpxreSjZinOvH7K
         vzvoa4Y1DIHKqDBrms3pWurMieLZBeNhImlRNAtPVHMRMRv3qmTo4jAiZRrLesSsJnIU
         M3YikHCTtwl1BgJynjXPd3DI54rC0Qa1L+9dacVlYq5eQQW89+kahjKZLusckpf4QPoG
         O5X7VoLdEFWSUjGvxdzakI4AThqkgTBRApZAqlArc3v4GGkMVvtBH5tTPKzs4b4FV6Yj
         LvxQ==
X-Gm-Message-State: APuU4Z8ndkgx8gudkFC5labF7ngi/4tpgWkfjBYANcTvvGRmkW/FjqWc
	kxNC3qDmei4ARTeAaqZUZ9KSdpcIb59Y/1sOZU4OyiPoGXa4POYeiDz88utPasVcWfQ=
X-Gm-Gg: AZFdTZeY6QVl6eDyPU5mlgT7jaSokqlGwgrGncAaBsqIcJEFKHa90cMEeasAL9vv0i8
	1v+O+uLZM33fV6WFWauPzzIqCrm2rsgxJSYa9F5V/pn6y8OEYc8Tz5QXODGGLbFq4KQvabOXO6E
	ghlQzyyLjhfxoh4gA81Y/OIyiFCaBhGMRYoh9ptiRAF0Ta9EqwopvqOfllXTws/u6mf19b5/wAX
	bZUxtgTMf271sluOIOEO10ROkVIqWyV4UMPWKG5zeQmzNbyfOkxIiS57t5h3Xa8DW6MWBDSGZnw
	jxssG9gLPKd1Vu7+RYsUiu6YsCsoSHlr+bbAAVfhjd6lt3xP/q+vMx6mV724XjEfv2+AvheocgE
	SHi+AvWqK8JaJlTZ6mYu6hZSSf4qfFUGjdmBRE15B9slQS/ADYVhge71Lr3Ui3m1WS4KzLVDUBM
	Kv1aXvfzWg5DrC7eK1vX5RiSarSe5jViax97hBWy0pVh66M7kBaEqndjONWjc0HBbuR3VjGoyC4
	Y0c14NEOwhaOdKW00Z4OhL4AKy1xPW/sR0NsCmdJdoWrLi9s8HAQgjXUqpAtReyv8wZcG1j9L3P
	bMFkE98BVNzr1dvWsOXxPhB0KhDEWuXkwQAS7tVGgQeObDBVZJGN3N3/6n3GggJSv/f7i+VEbRC
	zAjbFEHOYrGWQnqxja8U3h47CF+NQM+KQ2uvBWV+id5RruVJWXsvrXFhggBjO/dgvPFdyruFwU8
	ruoeW6OS8js1TtCVvt
X-Received: by 2002:a05:690c:6610:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b75eb08f76mr4534887b3.48.1796951213182;
        Thu, 10 Dec 2026 17:06:53 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:52 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 05/11] hfsplus: return -EIO from hfsplus_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:27 -0800
Message-ID: <20261211010633.502503-6-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

hfsplus_ext_find_block() walks one 8-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfsplus_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. THe hfsplus_get_block() then maps the file block to allocation
block 0, which holds the boot blocks and the volume header. A read
returns that metadata as file data, and writeback of a dirty page
of such a file overwrites the volume header.

Return -EIO from hfsplus_map_extent() when hfsplus_ext_find_block()
finds no extent, for both the fork's first extents and the cached
extent record. The iomap conversion later in this series relies on
this too: __hfsplus_iomap_begin() derives the mapping length from
max_blocks, and a zero max_blocks would produce an invalid zero-length
mapping instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/extents.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 7410704b9fe3..f2e2a2dfbc31 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -67,7 +67,7 @@ static u32 hfsplus_ext_find_block(struct hfsplus_extent *ext, u32 off,
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -375,6 +375,8 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 		*max_blocks = hfsplus_ext_find_block(hip->first_extents,
 						     ablock,
 						     dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -415,6 +417,9 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 	if (was_dirty)
 		mark_inode_dirty(inode);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

