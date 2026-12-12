Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072103;
	b=Q1nbVUXl2hvEBYwwSoZn950tCjhNB1DnJzxwOI9blzMRLhh+cLf39mZwXEsTGtiCK+/p
	 BXiakrVIDlypc8tatVqPI2xf0RmMpTnUx82X7vb7KJ5FfLtxI2Z7V2EU4CLZ+cH1F/8wn
	 ktfDdW8Suce8eWfNyuPy8xaefrPjVAIOxBVwZAvEQPeOx7KPeTt/H/0m7+BkUbL6my1Io
	 8ZfRXClFbk/zu9sJrIxKjPphktD77yDw3cc12WLdbS3+QdP+HxI7hb5gu7nGZHz/OowYn
	 3GO9RsZ9VGsmQFzoRaUnCptALeryFZa1xQ1v+rlK7zpgOpXGI2AB+kPmZQK9AhQinpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
	b=2PyTpe+J3XnG+8twBV2WKBokKB3PIIZtgc6Gr5XWHvmPqIUA+P3nabgRKdwqnowt+zhc
	 h7BhF4iGUXWTDFWQJPaVJVYeSHfQqPolCGoXqiN+f9d5jl6slsdmvFHyBjJ4mwW/A7X4b
	 lYrlzPcuJh240D4E5opaOIiVbGecNx6IFK8hgirtPjkpFOok0fqC+/GHVqeDZtBYPt7NY
	 DGK62hoMSHlK8K7fMJfr4PlpYix9U0xVwwxDIn9rwrD7P9B5DHjwJKQ6vNkEyej9kKdz6
	 pSFlOjHpjjI4STXcorES+0XiOfpSz1CCAl4KDfB0BGaIt+oFrSll134+Gd+qwWROEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nPyEe/Fv";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D510C606A325
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D510C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nPyEe/Fv
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so1006512f8f.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072101; x=1797676901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=nPyEe/FvXR8L+J1DrPx0yAarIv7tNjB2sFJ6zD0sfJwkSvQeNxSUeWElwtCwcsOgC7
         oFQ0MJGsoUWpS83yyWXixbHJ/x3C5D8phQ6VMMNH3m/pd0Wls8vj9Kf8pyVQ8WkaEhPH
         A8gJFICiloqBIIq/WCVEbF9XhtR9bwjWPSr+eapHR+QCHFqvEP9YUplifGjnXa/e9V0U
         h9OQ/sYvUDMK2vHopTzYa8GsrzULl34DKZ+vQKJ/DiNL6iZWEisC8boJezkAdbXo+rjm
         fqfl/R5ysG+naqJlhZD+k+9H2DbOMlm7lwwLKYEjvFwFxKahKRtrEyibMrt8moj08EQ0
         CtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072101; x=1797676901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFmXGo5N07dhYpGio9kH/IU3uD4Vvo24s5xz5ogd1w4=;
        b=wdvg4FZ4j67JJekyN8my8uLBKHQqMlhbeb4vOywpvHFcyLxLhAzBp0W60B+d6vXlB0
         IE7EOtLq2MwCPw+sluCS294SbYzamQPk0jPOhEU2R+Vv6gu4JUUUhDv5BVe1O/muiYZx
         +MiRfY5fFI1jy89eDAjIxcbRNwWcegyswOW2Im4umE+rdQlVcMvhhECZ0E0S6rgeuH/X
         fBr1B1SzcOx9MQIj1isvZy3A2y17mZIo/KqBjPc42AlweVuZb5eKHISJIfZYV9LNjrB+
         x0r+9Y2f7UlfsGCM9udCEQ7iHwuQh8kgpXmHS1q2NMXm5kJJdnl8IDlAjPWJLtBpSjGv
         gMoQ==
X-Gm-Message-State: AB4q+uG+ucr33OOcYm052DtxucBqFX2J43f84iUQD0/ISgPSJlUqQmpf
	mcUexupS/xWoBC2i2O9iOF2yYU3mhdDQ6KFDhWdEKgxu+vztIEXWvuAf
X-Gm-Gg: AZFdTZe9YQG+RUoMvo1omFH9RuDo3BFdZU160agkdQcoVQvpTYHQkCDf5KnPe9rRpNZ
	yNREKaRJ2FC8dT7aGjKU8PZGPVAAWyKiYfxVsDYHH/1fXGNDu8iBoiJxPbnmdKtVVYA8JmbDLt9
	oIdfI/gySItKkD7WbPjeLF8rN7KR/ZB0moaEtBMDu6h1H6X8+t1+bqMu1ZLUPfS8olrvLAS1hDS
	bzIlCdDlU+RGc7ibySgo/AAnBqDg8Sl0CFn653VMKJsaE0z6OBVnDneJjfb4gmmzQqv926dbdhD
	8ZxpV9S0SjkX+r5nMbEkW881oT+IgDghqB2Tw4FUz8ru13aOIXwfPfrd4F9EAPNivbclAtHSZ70
	LSpmautH1JsLL32t8R104cjPKJzoL4icHLjaGRG9QyidqV8eU06naDTP/+n1zwpNReLEHMVB/8Q
	oRT00/1vsFIEJwGUHaT1bWsp54sfsAI8ODQNuzcgRU+jgPiprzgF0IW/vBMV6qEV97Jql33wR5V
	lstOF2z/p8i1ssTBalzEM6LGuAu7YXydVv21GVetHtpEn6uNPJF3V0uS9iJXGcvP07meCc153pk
	AqFBT5hmpWXjRIvWkjhsNti/j+Jn5LZJyA1yxihdXA9WiFg3hvEuQB+SIG1svCXJNQpbhJry126
	HP0L5ID6nqLx18oICDh762UecVZVK/ooXjAadru+juoSQeN4P8S1R3uZcT7vtRXs=
X-Received: by 2002:a5d:5d0c:0:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4e55a8cecfamr1200259f8f.16.1797072101183;
        Sat, 12 Dec 2026 02:41:41 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm13762057f8f.36.2026.12.12.02.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:40 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 0/4] hfs/hfsplus: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:33 +0300
Message-ID: <20261212104137.78568-1-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127045416.1160-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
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

Changes in v6, following Viacheslav's review of v5:

- 4/4 makes hfs_bnode_read_key() return -EINVAL on an invalid length
  instead of zeroing the key and returning void. Every caller checks the
  result and hfs_brec_insert(), hfs_brec_remove(), and
  hfs_brec_update_parent() propagate it. The extents insertion path no
  longer discards the error either.

- The ineffective key_len < 1 check is removed. key_len includes the
  two-byte key_len field and is at least 2. Short keys are valid in
  index nodes, so this common helper cannot impose a catalog-key
  minimum.

- The original comments in struct hfs_find_data are restored and
  key_capacity has no comment, as requested.

The code in the first three patches is unchanged from v5. Their old
per-patch revision notes are omitted from this series.

Ozgun Kultekin (4):
  hfsplus: pass the key buffer size to hfs_bnode_read_key()
  hfs: pass the key buffer size to hfs_bnode_read_key()
  hfs/hfsplus: name the node descriptor size and the first record offset
  hfsplus: stop after rejecting an invalid B-tree key

 fs/hfs/bfind.c             | 15 ++++++-
 fs/hfs/bnode.c             |  9 ++--
 fs/hfs/brec.c              | 49 +++++++++++++--------
 fs/hfs/btree.c             |  9 ++--
 fs/hfs/btree.h             |  4 +-
 fs/hfsplus/bfind.c         | 11 ++++-
 fs/hfsplus/bnode.c         | 11 ++---
 fs/hfsplus/brec.c          | 89 ++++++++++++++++++++++++++------------
 fs/hfsplus/btree.c         |  9 ++--
 fs/hfsplus/extents.c       |  6 ++-
 fs/hfsplus/hfsplus_fs.h    | 12 ++---
 fs/hfsplus/xattr.c         |  8 ++--
 include/linux/hfs_common.h |  6 +++
 13 files changed, 158 insertions(+), 80 deletions(-)


base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
-- 
2.39.5

