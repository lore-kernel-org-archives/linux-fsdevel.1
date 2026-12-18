Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617786;
	b=M8TWovsrqAghYvzutFkGRBfS8HpzGYp5R9eTFD3+4yQxsRI+01JLiMF9m/7pFjj9Frm7
	 A9oaRWb3uLY9hNyXQyqq5+JKEwhN42AqB0aiWkOPw/FQRtcrX/fviWq1eBM+PPFtOEbpO
	 OiT9jiKhhoF4I7avcLQDp06Fso4P7uKWGCwmc/jwFGr6y3kkWz8V6LNp0cdGmuFKgGSPZ
	 4kqCI6Bp7uFmyr6eOIDcH0Z/55WFqRwCxtr+KQNVrZSjNhwFXAr3LyQgYu3EpLX0CDIgs
	 krhuaCZFeczYcrQnrAc3Wr2o2NRyF5f8SS8dgm8zET41knIr9whMJuNar/isFGnG+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
	b=fQsXpcp8G4R4z7L1wnERHfOmKbD2f1HOt4r/Jh3f1KO/ZK/XXEg+OAXiBKnEne3YE4d8
	 qAvTGWQRLbj37Bc5KcJwJCVibRaX4j0pD9HiW+vuxAxahDdepHXpWapS/c7LYsgM+JKe/
	 PgwPPS1CDFjUUGY3OUySGiTrPzOvu6m18s1BExHcFkan8MLnIQVBt8bEeL9VIfAmNSw1h
	 7qt8uOwFm/KzdZwd6sNhNXIRDz3X2DVosOemNJrhvcEdQRy/N3aSvJzMdW7Mvd6wZRC+j
	 cWxnw3h1+bzA4dVYWn/Rztkp8gYJ8KRGVs2Ku9DRQRvVl6s1y/tehogC10qPZsnpHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84002606A32E
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84002606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so22593105e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617784; x=1798222584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=zY2mBFL4eOjoZrKtHh0/+PpZaGPtE2b4xwdtev3Mrppb55DbGjopd6zoLKm7Qosp01
         A5S5YLP+pZvq7CljA6ySCeS9AOiXFWMmNOtiA6136tv7RDU5Hyb40wugSIwgyZXXh9NI
         z7DPPoQjZskXk618CssyYMc0bJRKfP6ncN/Ep54L9X2F44RKq2z6vVLjBvw5eZ/X1gVR
         ItKpoJif2Z3h3N8iRnUKD2QRej1uINTl/ejpmZCH/uxgNTCoNYYglTQ2c3G8c6Ouu3+G
         8h/JAtpYh8uFsUx/zyYOwj7SNC7+Vmu9Y8ETACUjoXk2AVrclF6EYie6brmfbVgL+GY1
         a8Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617784; x=1798222584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=s22rO0nLKZoYUUu9MkgF8ynnWzW0U9wLMwWqUGy2idjACxryic0aaFkMZXQS4aTBMz
         bBvraMJnk5PuigLph1gLIjhTQ3uCzHcTXnJ5QXpEQOI1f4M9uv0qeQ3t17usjTLZMn/H
         DBSArJtSndEvUnNM7gwP6j0blOqci+otvgEEnRrs7Prud9TEx6cfM8z8hLwzkl2EOjYx
         beoQM4/jBReZAIGtyFvMk/RWqhdje1kpPyjvYqfLTOo9letSqBEvApQkt4UZi0UJfSPk
         yhLUescKx5zoawdsdfWEVHiu5DFvToRIyCQBo7CGEyu71AcgqT56WuPIOKJnm9ds97jU
         4IFA==
X-Forwarded-Encrypted: i=1; AL+hErF50v1EsQ+HqX1MkDX8jdw6QiKz5aq/G6jc6I6ivZewyQjOAZSSzAEPkprSQYw1wWzMYIfi6RnCnNy3WGGX@vger.kernel.org
X-Gm-Message-State: AB4q+uH6IF7mVV31nvN10vFJ9KjC4wwilSukc+0Nyr2tmp9mGiJx48xr
	L1u/35fY+Thg8tNgoJ5m638LY0VgoPH5KhG2TPdgXSpDSJWQK4Wg8TJQ
X-Gm-Gg: AZFdTZeTGvfGJCea0GNBqiWR2xPi8u4Sjhr+97bTU8bfg1et5jDmeXHX8GPjnk84k7I
	mr2csuPa7950//2WBb5A60Y96IneEyHTZxq5o2tOEVhSsvNnTKZECYq2mbBbTZwBdchqj6gP0wq
	Lcm3dE5LwkKLe2Iwg09rMSJIFcnqRRkPtWwardZiQBlSASCqPTxI67B6aNM1eQtBo4vOiNhLIFi
	MD+ePrAfFr7G2icXsDD8wlwTW6uY/RwNiYykeEEkVV+KrrAqinsAKqdRBzOkMar+3MS5oR4peMl
	py3WSydEzyBuG2HbSvKZGo6utjPCq0DMy6/QRZxFYdQnE6bMjD5irml9scBWWaUFWbjIp530S3S
	lHlnQbwnIiaXynuIEhQ5uDJ1AxHcJPU/7SuK13Do+3mLIGbSJbneYOYh6Xp6gF4qXPevAvKeS/P
	YrZ37sCHCbehA2cocnGOJpuWqxD+RecOvPZxD4PSz5iMaMppAC4YMvLZTJe/YE4FiKSYoKQ6Wu2
	jPhPyU01jkB27GEOwB5aFdc/Lr3xcH2HuOF77AzhM/QjqqfnkxTey1oKxmBLgnA+HHxPr5etdI3
	K4EbmKEvM2GcDt78vcwh4sjXnt292OfTAJBwoF6PQwO2uHzc5azu7Pk2XJVpzV6X7ia841xHmze
	FiWCRIW9V9FrKc0228uyIz92f/TP1q+BQ
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr100667865e9.2.1797617783587;
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a0c3dsm11601465e9.3.2026.12.18.10.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: [GIT PULL] overlayfs fixes for 7.4-rc8
Date: Fri, 18 Dec 2026 19:16:22 +0100
Message-ID: <20261218181622.4088583-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Linus,

One more round of two small fixes from Chris Mason for 7.4.

Thanks,
Amir.

----------------------------------------------------------------
The following changes since commit 24f91aae050e10d3744a75bb3c93d357dd54f44e:

  writeback: pin bdi in inode_switch_wbs_work_fn() for root wb (2026-12-15 23:31:20 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/overlayfs/vfs.git ovl-fixes-7.4-rc8

for you to fetch changes up to 355f76d45b4bddf95e15aab6f2ea9a036450386c:

  ovl: check ownership before changing system.* xattrs (2026-12-18 11:38:00 +0100)

----------------------------------------------------------------
overlayfs fixes for 7.4-rc8

- Fix out-of-bounds reads when decoding a malformed stored file handle

- Fix a missing permission check before copy up when setting system.* xattrs

----------------------------------------------------------------
Chris Mason (2):
      ovl: reject file handles with len below the header size
      ovl: check ownership before changing system.* xattrs

 fs/overlayfs/namei.c  | 3 ++-
 fs/overlayfs/xattrs.c | 8 ++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
