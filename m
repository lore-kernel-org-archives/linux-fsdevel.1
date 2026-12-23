Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045306;
	b=Tm7serY4irnW4pQFCnLx2LnrD1ve0XdeN45Pz03J5Wep9bfCLhN5VtNBlAdVoZFclz/p
	 AyhUhJ0/P18AsI0ZJV/tEljKKmlp21KasTLvtOr4pk+EhB/ZcTi7FyPYKZdDfoO0+noHq
	 tZOduv1lCfMe/MljVD+AiR7XaiS5jVlnk5AMkOQWaLq3ZzaenJDqvGqBk4JB1tJQLjTvr
	 rfY87lwzBEttNkbggNZP1Yj6mGRJzi1gjWebGJsA0msB/nbklrQkO7NhvS6uBrR9KrjDa
	 oUeGLOa7giNWJUza90xr2iEw2dpwnPF2yhspvag3XDqq6hAVNtgE//CeJ2VIh7WqMxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
	b=ixKHMkaaAvX9zflAqA48j6w6ZhixrNE/n3bhO4VDIUXjKk8mj6eawhrN3kenY6oFtq4b
	 +e1/oLT4QN2/Xns18V8DGWQA7AEIJIxS8TNz5YMcgALQTT1Ew9sGqRk8x4XZWTWd9P+Ke
	 ha3ZoLVSw2ZC8j56M9PUpdfKFuuYpBYZA7mS6dpXRKNQV3Le4b4lYbg1rOwILhDXn5WKG
	 N4o4i3mqgCBTIFzPG50o59IEmQWgy4zXYp225hyD08EgHHzm5ShXI+Z4St9iLuHZhNAj6
	 hakhoxg2wCpmRzrTmgIBaUqM+ZO2xtyA977Z8DeIYe3JSHENfla0hdfMDbgT9vMGulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcyl5gQ6;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB2C606A682
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 17:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB2C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcyl5gQ6
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso3654978eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 09:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045305; x=1798650105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
        b=pcyl5gQ6thKuNbM6MzrmRGiuqi37n932+hzjG8t7gaVwzCVUWH8tjgG4rG8kE688G7
         kFzquaCMZWohmFvQeif8rf+TWl1hQFgx+IHHZhKziMhJfqGoahL5ljX4I9eJ+3/fJJkO
         f7oRuG3vu8LCKhpB6M93gxJ+IAN/aDY0hto6bSHJKKX66rxYedxtuV+hkokR/KBn7axf
         kCZ0xJag8Rbp98E3y0Hw3mTTxZcBsk5vgXL8wA2fRULk4UpeIMx/Dia7vFfk5fV4sypd
         F9mCXQ2cHX67tpMGajkou13NjlbSsXrFUuG6rJGQk/wSoVkCrT1AHXq5NET5Ls14Qnpt
         ZbrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045305; x=1798650105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQZSGcc047g1pXuybBRRsJmgWhZpqI+bRfWY5kCVtmU=;
        b=AKgEOXeVok92knVW+pPRCl2Ts0ju4Bj2gtNhcMX4q5YEl1Dm5vogse/oUAx/iMGmhP
         SzJ3Hnnou4vHexRAN4FZUxXfAXx5fkiaCccAhU0tmPQMnV+wZy14vEHTdinlBGsAmBrM
         zHC9yecDJTVga/xmPSmfTDRkphkFKXlDll63bHRrzP9J7UfU7+4GDQnQuMDB5OKEiFk3
         a2uQQlNmk2csUVoARr4GCfJYnoizFbCd3Eu9e6HBzfpC7ktZEXmHMUbfzQJ0dZ51yHaW
         YRm/PPkvHtJU6P1/A2Y3J9Zf4rrjXvQxEhA7m5EDfMKQgI8piigp4HjsaRo1xvfJ4oU9
         Mmmg==
X-Gm-Message-State: AB4q+uG4dHokrv/SeJej40XxiZ4kZrhGUI/IcqZ6ZH/f1fsFKMUffqyQ
	BfZI7rbzqm7AYwB1MZs8JPBIV+yiDoDM2YvJfXnWIvUFpz23yh8y2jGN
X-Gm-Gg: AZFdTZcQizOt/551iJ0cehN7mEKtDKSfvPNW6aLFSWUjgOQ/Xc+sGZUyoKIzIGheKHG
	j8iSCaQ04OC7fxIDxNxJgUhEfvY9WA5efmiO7XojiKjlZQsddLE6cpSlA7GYDn3zcWTY8vBpdW9
	HHdnnmu6PR26YEeX2sTqMD2dLzPa9EgxZvvz6GPzvzpAm32LI3bX+JD4rpVlQNLZN4uQefrna/m
	2TuDtLiIrS2DEzua37C3G6E9u7W8mWB0b4/DGEfP9nUcIfMAvM9rIZku8lu9guWrsWEDU64G7pv
	NcwWdtROJsMG7ZXvj/pvZR1bnoYb3ne3zYnjJevZfQl4sKbVZEEy6YV0+BZFRog/z8yDpBFYKqq
	EqOd649swDgIS1ROpIzNQ/qDg7mqojnEKjE0Q6dorDI3cIzypoQm5bT600oVb/iweYyAj7SGtYh
	N8vJM/FOVnpeXEz8Cl+BMUcMUaT84pZ6lYP0MzsYCdfmiWtaSBHyXl/f/+vO8M0Qe4u3y15bclf
	PwvFxSI2MLVFg4BCPtvMoE7Vhj6PK/GmUe/lK2CFtklTKu0GK1wOcLPHAHZQiWbPDZ5JgiODjHW
	+rWvqDW3eb2rDULjLhiLh6j9jq+KKeclP0jblTCq1liqKMhwdybmlKCNh2BmpMCDDOm9X2NuXcp
	Zj7TNxCSfpl4LYg0=
X-Received: by 2002:a05:693c:25c6:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38b180cdfa6mr8296261eec.2.1798045305034;
        Wed, 23 Dec 2026 09:01:45 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm43603296eec.20.2026.12.23.09.01.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:44 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] udf: check partition type in udf_relocate_blocks()
Date: Thu, 24 Dec 2026 01:01:42 +0800
Message-ID: <20261223170142.74762-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

udf_relocate_blocks() treats s_type_specific as struct udf_sparing_data
for every partition whose logical block range contains old_block.  A
malformed filesystem with a metadata or virtual partition map over that
range makes it read union fields such as s_packet_len and s_spar_map as
sparing data, causing a general protection fault or wild-memory access.

Only relocate blocks for partitions with UDF_SPARABLE_MAP15; otherwise
report the block as non-relocatable.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/udf/partition.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/udf/partition.c b/fs/udf/partition.c
index ad8dced..5fed394 100644
--- a/fs/udf/partition.c
+++ b/fs/udf/partition.c
@@ -161,6 +161,10 @@ int udf_relocate_blocks(struct super_block *sb, long old_block, long *new_block)
 		struct udf_part_map *map = &sbi->s_partmaps[i];
 		if (old_block > map->s_partition_root &&
 		    old_block < map->s_partition_root + map->s_partition_len) {
+			if (map->s_partition_type != UDF_SPARABLE_MAP15) {
+				ret = 1;
+				goto out;
+			}
 			sdata = &map->s_type_specific.s_sparing;
 			packet = (old_block - map->s_partition_root) &
 						~(sdata->s_packet_len - 1);
-- 
2.50.1 (Apple Git-155)

