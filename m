Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590610;
	b=Cl4AAbdPByju5sFgKXph80GpuUPzkcu5AyS2pzMDc6TwVJ3weIDSwr5JLYL8fZIg/HH9
	 yCasEkBv+FTKFR2PTeF0W0Kljdcgm/Iz+BIItlg3zvd0R4fBwGkqJaFLFzv8k/Rmm/5s0
	 4h7xQZkUmSZUk4AuAywtI5GkYrFHL/gJlRuxEUiH+5REKRdx+o0JAiQjBigje5Q5KPGQx
	 ZPiX0N3XBxYB2bwXwy2aiEC+jTEK1XG3db85K8wV7smGZskvS3vFM/8sFpmrhwEO5UAr5
	 4UxVx9Ss2Q795LRn7MW+xNVJrUmfX7dPg+Uqx9Okey/1zYU8LhVDHxe189aR1io4/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gpBCdzMqm/F5aMBVy7paS7eZ78pWD1IWtdMeWBC1X7I=;
	b=tog52CGiY48rP2knSNQXurL17a8RiD8HO+Jt8I/hvAKoYjzzV4R0HA5czXJUuukiglnV
	 5tD5ZG2AJpJC6mejYv8wCgwc8XS2ftIOgydm39QMKs9TTK7XJVRgBX0SsV57U9KIOMhCl
	 0rKYOgRwX0cy2qHMQPcK7A9hvNUynJv4fObQyqfx1Dh7VvqfbKicRntFx9zk8aolQMbb3
	 WM/Q48n08H/qECPeEzuYV66DJopU12PrQ7K/YREYjcHEe4DzmZubFADUuUfIg8qKWBRP9
	 c2zz8pHCjP+D3GsncpUGJmO3l/yA6Gx9uwzzCMPGrcxF51OfoxpNHjBQxS/RG3XoE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKTRtKJk;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A72606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKTRtKJk
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387504e1934so2801510eec.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590609; x=1797195409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gpBCdzMqm/F5aMBVy7paS7eZ78pWD1IWtdMeWBC1X7I=;
        b=xKTRtKJkttOt4y5bzzcfuO+juteLkwOIAgNPfFehG4mFHXvah4Aq/46CSxd0KDC7eX
         x2AqTzthI3sCX0pBpU/jro02o/5hg6ZDcAhPB5sGT6LRnvuoV8TnffOkMYY18I6Qt5Mg
         Gfr8b3hnb7V3GTQvsXmlNIbFEqlXUJ6s8E4K9GojgMokV/Fnzi1WV40H10G8zLGXBDw+
         ENy41lUHdmjYSQtvTFoRKozFDVKxE7OuNYnuyp+YaHxjSUEqftU8mgPLEQflFuFHWdAG
         tZ6OICRlNfHAl3jmDUOvK1RiiuXBQ1WQ8RqDuSHbNu1YUMtMPiCbWqAcbSrzBjyAulV3
         x4xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590609; x=1797195409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gpBCdzMqm/F5aMBVy7paS7eZ78pWD1IWtdMeWBC1X7I=;
        b=Z0N3ag2Mtx0nWo4PDN6t7owJduEVmW0kIDBpnvteY2keP5vzncwp7w/QcQN3moycCg
         euStQmuw12ih9Ftg/Dyrz9l9/ntulZyEpyQidK0+lbmvBT5gmx5N8heWwkUzVdnp72JE
         ac32TAu3TXDp2LdfMTwdtM35SOpQXRIAiZdicJJeDwYk3mOe7uFaHXr+i6uPKA5xAOH5
         bOT86oRy1KM6KnjhntoGw6RxC25a5Lpl2yJMQgwhJCCvhCOcSS9qfTmWwq0cx1Z+CuJF
         5x81EVogrnimn9akGPEcIRI6nxu6VHl2Moz4X5sscgmgHGE0mfTBKvYsAXVPH/FdVcut
         3lBQ==
X-Forwarded-Encrypted: i=1; AL+hErEIiahocAzXY0t9vsBFnQ6Vwagit2FSYqhu0Y4/Z024KVLadFaqMFyvkwr6RaUDCWcJeh0EYyLcpo5/9kMu@vger.kernel.org
X-Gm-Message-State: AB4q+uHfhxv5AvvYUEXnRkIvl0ZHhJG+I21K6ZhTOfjCwZCCFgXSNCdu
	W2PPJ46iKX7QS7WClKUqRX/aJrWVFzt67aMqelwkRxPTXQ9AKS1OuySA
X-Gm-Gg: AZFdTZeVrnJqhP6/59P26IrCE+wtqD6Q/yhiDMcxT5R+eABbZFQb7eXC1Y8TUKuGGyF
	IGh7jadqnPvi7uDls5WiE7qhaVM50xdaQ+vj9tHT+FUmABqn3PB8Oo2pHB8ADU5OzzpZkRJIIZJ
	wtPbo9ERgsupSvTtz4JI+cBO9n5wOcIBm5cQvgcB8RrvobQ7eIEpe7mAaOHV+1W2//AaCscXj3m
	E/Wi/tlgRK4xf1/Q3sGA84jSTLkyEfdnIcSp1BJdixKie74KS+ApYXEQYMnMwUg1Ke7gfOk8FMt
	iKef9kEXuSGlrLzkaH031g6iJ7hLfvuXI1cjM6i40Jd2HaYTv03FHjXYnMK+2yCvVMymYxITidB
	wggBQgRaXbwsZ++M2w9di5PJvkgWx8BLzhtwuoOvdDItiPe+oPcS6eEN3bl5QRJ1zrZzoRWNgaP
	PmhpBvPjWaaEC0AtEiAwUG0RkqLu3gwGLnpgFpnzI+ym+bT1oltC0O7Ivl7r9HQyQu9ougwmTsh
	TsdCnDS6NIs4WvcYrQ/1n3gmOVlISiTbquBCmnnXIjKo6k1Qc0qmwB+vcn4yHhY4a9XU6E0KFvy
	aiH6M4yRFuikM0TFbHpZtw1LKEPp2uQycCmsYISPp1qffpho6bqwd4k=
X-Received: by 2002:a05:7300:51d0:b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-387521b3166mr8919240eec.30.1796590608859;
        Sun, 06 Dec 2026 12:56:48 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm27368509c88.15.2026.12.06.12.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:48 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Mike Marshall <hubcap@omnibond.com>
Cc: Martin Brandenburg <martin@omnibond.com>,
	devel@lists.orangefs.org,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 1/5] orangefs: clear downcall trailer_buf on copy-in
Date: Mon,  7 Dec 2026 04:56:38 +0800
Message-ID: <20261206205642.1575700-2-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261206205642.1575700-1-zong.carry@gmail.com>
References: <20261206205642.1575700-1-zong.carry@gmail.com>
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

orangefs_devreq_write_iter() copies struct orangefs_downcall_s verbatim
from userspace via copy_from_iter_full(), including the 64-bit
trailer_buf pointer field.  Only successful ORANGEFS_VFS_OP_READDIR
completions overwrite op->downcall.trailer_buf with vzalloc(); error
paths (op->downcall.status != 0, short copy_from_iter_full() jumping to
Efault, or size/type mismatches) jump to wakeup without clearing
trailer_buf.

When the pending operation is a READDIR, do_readdir() checks r < 0 or
op->downcall.status and passes op->downcall.trailer_buf to vfree(),
forwarding a raw userspace-supplied pointer to vfree().  Reproduced on
v6.19 with KASAN (WAIT -> READDIR downcall with status = -22 and a forged
pointer triggers WARNING: Trying to vfree() nonexistent vm area in
vfree()).

Zero op->downcall.trailer_buf immediately upon copying the downcall
from userspace, including on the partial-copy Efault path, before any
status check or wakeup can occur.  Compile-tested against
v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: 382f4581e67f ("orangefs: rewrite readdir to fix several bugs")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/orangefs/devorangefs-req.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/orangefs/devorangefs-req.c b/fs/orangefs/devorangefs-req.c
index e5c60da7e677..b66a1e49bdd1 100644
--- a/fs/orangefs/devorangefs-req.c
+++ b/fs/orangefs/devorangefs-req.c
@@ -421,10 +421,13 @@ static ssize_t orangefs_devreq_write_iter(struct kiocb *iocb,
 	}
 
 	if (!copy_from_iter_full(&op->downcall, downcall_size, iter)) {
+		op->downcall.trailer_buf = NULL;
 		gossip_err("%s: failed to copy downcall.\n", __func__);
 		goto Efault;
 	}
 
+	op->downcall.trailer_buf = NULL;
+
 	if (op->downcall.status)
 		goto wakeup;
 
-- 
2.49.0

