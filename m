Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593477;
	b=cqZktezgCSZR4cPWpeD+2t2JnGc1lRweWQ1WICdJqtPnpBnRbusm9NTanPotTuks1tyQ
	 xZ2jWlSlCQ4NIWaYmGe+5XhDum4XY3UGBC2pVjSZB37zH0z3Zxt1J7wAGWQe/wIEMVrxX
	 Ecr9k7mvA0OehTGJQZL8qNjHwjwNhzB67eBDF2yeqfQcgd0ECBT92dtceaTj9fYeKA5C7
	 YtsZldJAchWVEoBsq81Byg6uHm6G3tig3a6MiRhC1/uMQ3PmVy36la+oeuSv27CJGFWfm
	 Ga2GhMVtkrUcc/YMr8WvNa+RF7kaxapO2O+WxISj/TuIOvDFxHhQJe7qmpUp4Ud5n+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
	b=LusEI1uNP/i0YBui9mJe4JICmQWd1Zx7qekUPbBF4/prwgXLH6++QuLL9Au9SfnJKj1s
	 RGVcM+LLFHSv4fFt1SOhhetdgRjz24NlYdCc2rhqEFWOwKZ1YI1I6NLbShOsHOBXckTmR
	 tIPV/AsDGZN1tCx9QZrQbhityJO9EJqT2NC6BuLYt7g6a1tG3kT2VsrrGmz/7atsXyS3Q
	 /lc38miiHE2tBIwQIRN1PNmn25nAqutzjWJ1XqQas8IFlLNFotOaoaBwDLq8BSuPXMPC2
	 XWqjPEYWifEF7IEiByCyGKrZ62lAgVSQwrQ5hxGOfeeXtdirGPAMQ3jF2h5jaTHDkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxpbw8R2;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4966A606A31F
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 21:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4966A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxpbw8R2
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so1880272f8f.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 13:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593476; x=1797198276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
        b=qxpbw8R2maw5w1N56JlPWI+K8cuP5ktaPHsdjKg0xK3NVK4heHeWjzQhyRPlbZVsRS
         +pLGLujbmJUhFY9gIZm/wbD2ip5Eefy7lrntYzIufRtdvD/vsR47IwulJRjWopltLKe9
         GWmjcsobo3VagueZqFR8UwQ0aJ711rIArfT8ETeSSOIMSFrBypUFvfoFE7O5GTYt4poN
         KL4FvOa9Wah+Y2o6KxGiUa5drkSAQWFc/iOBN/xb7OHyHW+eS3wQDe52H/oWi5b/5Y2k
         k3B0BFxWusFYEBM9d/VgoJyCYq0Rc5x7p2bgl60Knjcn3bXqunLDa++0x1EaP8lHh6l6
         783Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593476; x=1797198276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMtA49ZTkwkSaZcoCzRPyBzSpbguDxQuK5ik2C6t3qI=;
        b=N9w9PYjX+g7KjCbMHgLwpp0dZM2hGwMhnqBTJ9a3KmgLUqXAENYhGsYZPSwrWZ7KTb
         uis5qEp3Bq44AJqBVi3js8Dzazh4MnofNsBnPhW6GD0KxvalTYgNhs1BT4Rtmq+5NdWb
         n13VOojmGCJTxOT/YPqrd66uCqRjxM9lidNakjKUdn3/vHsBXc2Tx97S6Ihwyr/n3Bb4
         EiyQN9ydnfzRpYs4qIzZdlo4gRMZQB8DAWjiyvJ9hIN8IYmGEIO6R3tLQnR3OV8fTRBx
         fqox+c7eBdVGreYy4EQfE5mRbQEkFPJ5C+ZUNYGaM3R/Lh1EuD+8iGlrJBVF/bUU6xkg
         SXuQ==
X-Forwarded-Encrypted: i=1; AL+hErEFhUbViG5Ie7mfTdJO8c6WZ6SKyYeBmMgX74iX39JObnlsahgZ0/nOJ3wbEmNLJ8QZ/3Y/qf2abVrPG3xP@vger.kernel.org
X-Gm-Message-State: AB4q+uFV6ggTO3NCd5RiC5oust4jak9yFCEYM9j/vW4R7cP7MgafyKFs
	EUhHdo9bBTlfHBom0GLikKalXOb75D+l2IqBkAeGwCwjGz3zwUj8slWD2oYZAg==
X-Gm-Gg: AZFdTZeSBP0QdUjlQ3UrpgiS+R7lmsTVKAHRoBaVC+DpWY4KU62CASPzUuW1TMoARZ0
	SgwDRC0g1J524pMBFP9NLaK7z0N7uaBeZg3EA8AXHaXSRd5JZ2z0AtzOdMSi2DIRWmw2XW1Gbl1
	T47ESnGwLXp2yKPVEo3+VhG/0xf26PYJy9YIi/tzuTEXMBISOUUsk5zp+mrVnRyEpAfFPvS5Wvp
	X6tOO8V2SqkJ0uQJXrS56OzjaZ6G2ZkfxBrGikDRLUNha8gVaQsAzZkkXBmDuU+6iTggN94gLrC
	FnOegG2XbbWXFT5NXZkUBdN8op3QFjlDh7oW3UiNNowsOep8JwHnIwfRtApUZ8dBr+MB6qmPSWD
	e1d8pkbAnbyLRdU1ipHiB6nNOkcOOaogkbbVexrttCYor85pVXI9S/xgsRDb3VhXaE+b8njfzZM
	qiHhv+HRFxY/54cJ2q4jZlZfuM6kJMqFJtOXOake1bdlC3ooxB8OnE7X4iC/TNTiwlUjeFn8Xgt
	HyvUd2QAFaECmlqyBj/ErF923HDJ0eC0RIy/dMisBFHPnl1ouerUsDXf48d3iZWeXZ67e0iSWqS
	1o7jxFw/udQzdr859p8433LJHz8pptSKh6yh8nU+hkn5lZAz3c1mHm0MyRXTfNEz3c4FipuHfBJ
	NwHGIqr6K106CiU3qdgiylecENQsjr2SBfMZ3+vo=
X-Received: by 2002:a05:6000:1846:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4d1e7999392mr20055579f8f.11.1796593475481;
        Sun, 06 Dec 2026 13:44:35 -0800 (PST)
Received: from f.. (cst-prg-10-203.cust.vodafone.cz. [46.135.10.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm20213959f8f.36.2026.12.06.13.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:44:34 -0800 (PST)
From: Mateusz Guzik <mjguzik@gmail.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Mateusz Guzik <mjguzik@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] fs: fix sparse warnings in fs/filesystems.c
Date: Sun,  6 Dec 2026 22:44:28 +0100
Message-ID: <20261206214429.50817-1-mjguzik@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
---
 fs/filesystems.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/filesystems.c b/fs/filesystems.c
index a09f4fd95ac0..319fd02e1667 100644
--- a/fs/filesystems.c
+++ b/fs/filesystems.c
@@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
 
 	lockdep_assert_held_write(&file_systems_lock);
 	file_systems_gen++;
-	old = rcu_replace_pointer(file_systems_string, NULL,
+	old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
 			   lockdep_is_held(&file_systems_lock));
 	if (old)
 		kfree_rcu(old, rcu);
@@ -283,7 +283,8 @@ static __cold noinline int regen_filesystems_string(void)
 	new->string[newlen] = '\0';
 
 	spin_lock(&file_systems_lock);
-	old = file_systems_string;
+	old = rcu_dereference_protected(file_systems_string,
+					lockdep_is_held(&file_systems_lock));
 
 	/*
 	 * Did someone beat us to it?
-- 
2.53.0

