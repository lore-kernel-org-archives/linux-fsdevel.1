Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652815;
	b=E9vI/yJYlc5MBR/3wtO6RDL1AJVducqf24ch270ZtZYAHASmytcpmqpR1ORzrMxFD4xK
	 xZ/ZzjkOpdXfb8Vz3C2JUob5o7NzvLPvZrOgRyey29nSjP292pcOOfIO34s21N6jPsxy1
	 G8ppHAW1ZRH4U6jX/uVNhCZouAoGSeEuRch1AQXkvxE9FcAh16E8DeqCPb7c14sj9tLRY
	 41T/RKxA+AB9vJ+qwOc7rdnupXpOXlwj2uWayUJPhIU6+n8RBp6mBmaqKuAnJVtzVp3D8
	 Hecl36VEgfujESmNnZLO78Lf92B2HDayLwNmLDlZ/inWpSvwCU2GSXs49Px1mQcTDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
	b=qmSkO/nsGjMvAAqk270HtUxUs0lpMpiPa14UAxS6Xrf6lxfEJzfSG6u4djLQw5l3gylg
	 YZwkqrWKrU5Ig77ou+O7PYrsYJsI5dHIUcKuvLzY/kO3t2wtgikmmRlz1Ky7ZfszaZVn1
	 tYyFImQ6UEVVs6RUT79yf0VZnI1LRHpbnD+vc3eYDBKzBmeiIpNAyJMzfW7TtvT6+xXdY
	 ZI6Pb/vtJqLfss92aQem/AkujFHUJrtZTc2zJWpe2n2E6nmzYVs+43dpV+TzIaa4sGVBK
	 NrOGn5o54yGMSVJu1UK/G0vd9CVJQ/6jmQZanEvYA8juaLWmUbYKGlFlH3exGZpI/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5ahyxPK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B784606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B784606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5ahyxPK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0621eec70so27150585ad.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652814; x=1797257614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
        b=V5ahyxPKFZprIHNo0R8NhuLIGqcNa/UyFKjZGauMDaS5XkOegcOwE1w+8OYyzO0AOf
         u5ZzpCwd/ceix924jErNk2TX8MKUU8LbAA7h+nmOUfT+by5ppkAz5IYVwPHbTEiqHaWM
         tbjNwxYdErlqt1dDRH0TdvLhzrm8ThcciSyRRnlPhsYOJQeXRwMmnmkPYRKb8D2KynSs
         KmP9/BqJ0A+Ct36EclsidgOZUVfpXTKJ25x9zWPFgRU2wXQOfKhxKZU5DY4AfotkWHyv
         of450MHGsTaWZPcbdlgSFigFDXFl/nW+Fbxpy+RWx7GyjK/ciRLpumDBUiTvdBL0k+EK
         hU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652814; x=1797257614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWxpeJOzMskFNbIzwfn1OZFfHEjlXUJk8WIPkBf+DTM=;
        b=kBkZj/ud/xIX4Qq+UiO0sxiMQr79l7jpnmbYaGdSjb3gFkB/1hZwvGEwI7kyoWin8A
         7dD2MY76zYz/7UxSjcZMxXtmRBZeazGfOiAjk+QcstH+2Sml+xbeFDxXJshcjkqTV8y5
         4iA2xAAltNbfTFPnIbxOE8hwe0sEplvb4p0M1yVETnzQex1jr8yPwz6FR/CZ9fniaGE+
         p7bYLSlSE9bYwpWWuXxOV8zPZ3eRBgVKJS6gdtH8T+ZNzz/orcfffocODHFxzvngtC3M
         DKYsV9JjtdabT1iQke96XIA2WMDkktPW8C88VGQEGURy9HDWqyzWNQa7bRJ+4mP2OCbv
         uNWA==
X-Gm-Message-State: AB4q+uHKc0EGN3dx/iDVl1lpA3ahGnQR9kQ2Gg4ttoD9W86LsYxrNEWz
	P65H0bctLsRgnuG03WxF3Lu09D9W6VSfUGw4hGjT39mR9bE/cQM7Ac3oGy/cSu+FQgs63w==
X-Gm-Gg: AZFdTZf/hZ6DCcL6boDr/mhWG7ItUcieueML7uvRWJ2Y+/Xh+/+04/oBfTIUOAUeVA+
	hAzY2zGIf93pF//DksS7BcOCW2fuXVPM6stwv/IAtFzDNG3WXy+2cOTAX7pA73nQvezUyxSB/hF
	jVWenHGW1CEiZ184EEf720x/jdjxMdpe6r1Ncx81wVSON6rYNbXf0cuTTYvC07jqd28JgRjrXPN
	RtngZVodfxDHsaSL+43IQmQDeLtZM0HHdB22gHoLqzXsvh49W1mtkLhRFRUmGdOXepb/DR+RHV/
	7XBjKkR//ctTXI7bqneBbl0tPUYj4OxqVl4a/OU7Pu6QrRNEcin8Ju7rDxzdraVQn061DKVwVyb
	7YkjPZO6yF9jIRQtzqvMbEAXlqrDfKlHPty4ErpRr1ktAmdWXvBIuNQFJC+mrpBAysJBNt0omYs
	ycBaO5y3MEz0/pWEe0OzDZdpQZdA1/h4k1BifodRuvFZTdk4lfhMNzn7cfD+7Fab4yJUBdP6Lvd
	bx+0zDraWjlVstn+YgU6JwItUog3yj7vWHbFRFQhahanu2XHAnmxKjKpiKMQmiPv/uNKP04exWr
	3uEeqXy1gJyWVRPINsVb3KgAXK5d2EXmKknZ
X-Received: by 2002:a17:90b:5845:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b5e06491a8mr9648289a91.16.1796652814436;
        Mon, 07 Dec 2026 06:13:34 -0800 (PST)
Received: from tmp.iUX4IWRKm6 ([110.180.128.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm23617571a91.7.2026.12.07.06.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:33 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 1/2] writeback: export wakeup_flusher_threads_bdi()
Date: Mon,  7 Dec 2026 22:12:49 +0800
Message-Id: <20261207141250.120253-2-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261207141250.120253-1-diangangli@gmail.com>
References: <20261207141250.120253-1-diangangli@gmail.com>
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

From: Diangang Li <lidiangang@bytedance.com>

Ext4 needs to kick asynchronous writeback on its backing_dev_info from
ext4_nonda_switch() without waiting on try_to_writeback_inodes_sb().
Export wakeup_flusher_threads_bdi() with EXPORT_SYMBOL_GPL() for it.

Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 fs/fs-writeback.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index 15260cf2a29b..4953d46e999e 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -2557,6 +2557,7 @@ void wakeup_flusher_threads_bdi(struct backing_dev_info *bdi,
 	__wakeup_flusher_threads_bdi(bdi, reason);
 	rcu_read_unlock();
 }
+EXPORT_SYMBOL_GPL(wakeup_flusher_threads_bdi);
 
 /**
  * filemap_dontcache_kick_writeback - kick flusher for IOCB_DONTCACHE writes
-- 
2.39.5


