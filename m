Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589447;
	b=VmHNcgxoB2uRYH6cgacqLZVv3CQsaZNytP8YqoR7+5dnH6fUzFlw2bnm6kMDrX0c2pgf
	 y63WbS9TDTMxPTj7WgDShunviWEVYFdcHJ70wTnjxpsAlZ0kq1V/AZj/2p9lXu97Zxs2g
	 1aKDFCbUNg7LGjvsPCcuR9Mg65kJzkEHm9snaA+zctG3gGXcOHv3VPoh2YpFVYBAcfEL7
	 qcTbqbbyBcJm9iGlc+wV0q31is/d0TMPHstlbFfaVnu1yTYTlm8N4teoHGJYZZ6SYSRAq
	 dvzl1p2eA7/ajA2j/jgCCZI7yTIZuAhqyNZH8WAt9Lvkm797qU41+Y2erTVlzS0zGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
	b=zERz1Avj35jSvEDUrKX+8pzZrkDFp4TvkRAWcwrgJrNhJB8XQ2xtbyre+6LuYW2vlKOm
	 U7u/Fihug8/AdWVyY/Ayisl+Bwxq1WusGektVDNOMrEKtE3kUP2eyXhOVbRYfY35cP2wm
	 VehJLkd1LQryf7R017aCdOAq6Dyvv2gktJsfhDe9Fnh/PVm76r1uxBlovGzpKJwgSGNvw
	 fX680pk+rFcPG+NbRHcyzN0/8H3s/Gy/GMSdyu+gQ+2m9KtIVfhUGdLkRHMEirLYJOiMe
	 wN2LdFHEs5M+UzkWmItszOqXD/0jnoBghGWPU7SHN9gEFYI9ilhVRnMxZZflLxnxlFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27158606A33D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27158606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1108837a91.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589445; x=1798194245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=GAZWXGViPRMqn9sZ3wjtJbw1omZQaANkVeqzW5S/ibywOvWn65QRpBwcKjvOvvyFwd
         ffUb2y4/HLBnbpgvZEXOyGMMON2yo5JU+NdsR+C5C9hFfGLnCbRn0o0QL+wR06YorAcl
         Nk1tb1lNZCcqkYph9tWDYrUko4Osg/ohifZkTrSWYkOyxXMqRMEGhntfdNbWjS8k0LSx
         fChPf8MXIUOiU5W2ZTPLOZ2ns4VwkVayysBMRbmOCRo+UOCfOpavHLMq36XRnQ/RdKGd
         aBetLtUvFhjHUouEamhiQOHHPUJIQPaOAR6khh4jfP99y6tJZaAOzavCHBe7xjYUvCtR
         vMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589445; x=1798194245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=oQRTOdSlyYOCfDG7zUFKeWzdIa0+uLIp3wmqEKq6Ve84s948XDuyztpqBlcaMGvp2L
         RAnEHTIComuZ7xD5N/n8voiK9WAaT3PDHKzLzzEIURMgKKlf0kvhikvB0gvXvOH2pOlB
         R7+bW3MbU9RXr+zvNDVoNN4b/GxVOH35A9mUtjDduBuc+9X4W3iVfaBWFqwXXjF/a37K
         +d+r9H4Ng2RTyieYhn1LFrxrCOZrg6fsFJ2Z9RYCjHeASQkVyJYaikMsodE9Sz9iWMgT
         v4HCPYMVycDOmB9k+k+FP3ydTsh3cFYAvGkqZ2RuJlgjO9yyUbBzFt1vt9uLnVMEseXu
         Ax0g==
X-Forwarded-Encrypted: i=1; AL+hErH5saDTLs3Z4QMsu4DvdKfyX2e9bVvr52zk/pX2kJK6H0zENguSsbF6RPqlgvLILvPbE6iP7ILBDmwP+Clj@vger.kernel.org
X-Gm-Message-State: AB4q+uFwStsrN4yfmpmYyBZXW6tdPW6rgjWt2+R/zEDhvbaK8kMCJe4t
	3RftxJr7q9XtMA7bDDzvlARXgsXI9mRcS08vcqY/UIdZWvY2X9DhtOnVAU0+JrueGBLlwdbBeRI
	PdkQnkLA=
X-Gm-Gg: AZFdTZeqs+VeBmln61SiUeVIL0phA3fgU/I1mLzHMN/9nCLbcXUK+M1R+cXfAdDBdDU
	/JKhkJqvr+O+I+RsR/GB4tzt7I6wwv3a+7WcShA0w0MJs1YElVmLF8g4wiOrmyUlrgOwYVWbe3y
	FdKXLEgp+GpLwVyKA5IPWNB0YhINT63y8BJ5DT7WQ5xC7J094a5AxO3/833iEQ1octPFa7uWqUJ
	1+MSINDArO96TU8xwuIGa1N5ZplKy3/I9cwn42y41GZaFiNnPbn1Gb4uaBUmKSsyzw4Hhn9vezk
	LZmCBWsNLT6vX0cIrzFLFjDKHwPu/SbAO+t8gSwNDFpw0VVzEuX+5Z+0tO+jctKvo9cmmkR+sIF
	f1Ngza7noU3ZS6yLpwe7eCNYwffJUSgxPHCpl3cd4YIIDSyV06Di6KnDQqnrMXDZCGzOtsJzXlJ
	owXpCAn4bi3Z1HzND5d/xdDj/bC+p+dNvbyGBMLTaoCixZaNyk13hu6SA0VyJjzr8Gk5rDQfWt5
	BSabCuiSjrojATmzto4P8WmSUcs+vgiTirjILchxYPk8HUdp+g0HqOQjAXnbKbX2jafXqLccWI+
	uk33QC9VFpr/dx6vFIck0xFy7H/RZO5kmHNm2AoS7DBmth3HbJAah50=
X-Received: by 2002:a17:90b:52cd:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3b96ffa5d5fmr3932662a91.40.1797589444974;
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
Received: from localhost ([116.132.239.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15223995a91.10.2026.12.18.02.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 1/3] iomap: check ret < 0 before comparing with rlen in iomap_writeback_range()
Date: Fri, 18 Dec 2026 18:23:51 +0800
Message-Id: <20261218102353.2641547-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
checking ret < 0.

On 32-bit architectures where ssize_t is 32-bit signed, a negative error
returned by ->writeback_range() (such as -EIO on filesystem shutdown or
-ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
This spuriously triggers WARN_ON_ONCE(), renders the subsequent
"if (ret < 0) return ret;" unreachable, and overwrites errors such as
-ENOMEM with -EIO.

Check ret < 0 before validating the positive return length against rlen.

Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9e72ab9d56a1 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 		ssize_t ret;
 
 		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
-		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
-			return -EIO;
 		if (ret < 0)
 			return ret;
+		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
+			return -EIO;
 		rlen -= ret;
 		pos += ret;
 
-- 
2.39.5

