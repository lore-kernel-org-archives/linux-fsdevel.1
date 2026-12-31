Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743629;
	b=1wPuXvqXbMKeWIW5EhgSBFSh4EE39WOgNjHUUadYhQuDpPHQ+wU71lZtijVj0mLUaXjV
	 dclCEB6YAxSY3G3WPIhxwyiDlu2BNto+aCTX9GkaZJuZ8frxdUWH6g5IK9JPrOJ0wNDvA
	 YZ5ZBcdHMOdmp4T95RzSsPUyd4dCiRgdnTZCoaOEFFeVg+rsIBfAt3s+/6+DGBMQPD7Ty
	 MvlD48U+wWCPkx8zosVHIk8/MQ4LSxqu09qoSBHEWD+/44X/mlG1DEuWZ4ygqpUmEL146
	 6foRyEuAAoL/mQNyySx0Oco8q3+ksBUwvZubgnOglgOqAu8542eJqq2i5z3OJEojVNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
	b=LwzOtVuS3gs+/w6v7fa5BIyn2Bjr54PHckKW/HN4kW1dRjqove5BTjwLRORrfElDoos4
	 W7+tNgSIwBXjSdNFBBG6en7W+SmOGkVqkMD5f63DofXvWf4au8lSGwKwi62rmUEeocu6m
	 jvjsMwZD7CzyJOoMpS3gheCt6ohO14Gb7gd+zmI+zRbdJ/qJKgLQnCma6iya/eJLp7Wi9
	 Uqi+cv1JRo+/x4wEBgT2nkfdsKuzxVoRMZCDpTRvw4UIhtHtH/jDEBhrnCAmEQbprUlZY
	 rCl72WnESe88KkhhrcoXlIi2GDdmhRMIWuExy1f8EehJhJPfmgfHqxJJVuAzkJvpJAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067BC606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 19:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewsS2NgD
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7576cea030fso1891528eaf.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 11:00:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743628; x=1799348428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=ewsS2NgDm9Abvcq+0UDzzgHvwiMrrAYQRcaLZeKQH7gQzFDfEX+VHznMVPA77L4d2y
         PIXa0zzqoBFICL6TCM+cv/2d2JaJOmFDYEvt1UrboeM7GHHe+zd2tGJYk+JU3Y/Wij+y
         D5nUSCELBQF0kBy7wp6GLAA7jhqny3/8BcUd20DcR+GZnZjZpb1bGnJ1RBja+3on4bqN
         S3neXLZorlu/pDEMHvKhmaUkkvSFjyBQw90kE+QzMZSMh++AfIdC8ZfK5au8G2kw8bOV
         oqQkA4GzOdcy0S1sJh9yDe/L6nCWuH4WK32WZigZNtc51w5YFPRJcxhe9nvxWS/YNZTa
         pa6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743628; x=1799348428;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lnkjEO1b6dm8AmGYsEejh+hYroMFCNrB9DmCSTtwfP4=;
        b=rXMP7VWUEoP5E5UcDbCMzZ1OgXCCtKndLWXGsbivx5wzqQivILrOgo1DAiPtwL/M/a
         tt737pf3VPqalivX2Y8wBXbtqJojmfOh6Onu3tkzNh65VUspUA8229nllZ4OG5kqId+5
         pCuI2MHTyIaaFNV1djJpoTDlheRoYiO3dMjknpDeo+ikwbOHfwxNNI0mtt1HCPJXA7yZ
         nrTRI834m3pK5VJkgrRviIsy1CThIFldnNNTwRRElCSRM6m4ukh8GQKwXxkkldCwds/R
         aSK59BH/yCBg4rXzP8yer0S1k1q/p0rKLVPXuMchzVrwLLV14y1JrE06XerNPXp/0KKo
         Afhg==
X-Forwarded-Encrypted: i=1; AL+hErF9vIryhQSlOQUMEZ6Gwz63l05+AGYNWRa6TB4Fh1N3bG21Dca42o7xr2uH2Zro184XIXbO7z52jdNxSdDt@vger.kernel.org
X-Gm-Message-State: AB4q+uFuvTyG9IIXw0EuVp6udqVeR+00VccvVSrC2IePV+E7dj1KKFcb
	+ClKMav8dGZAZOZqkvcVlbKxJstdBkF/F48k4b1sFgx0wV4DuNdAYlZs
X-Gm-Gg: AZFdTZcQqmfq4p6coZVcK/ujp4W4OsfDkGYCC1n40uBviuure7GWt7cxtSYgRuxMF+1
	TDpTAyS8Ku/TlIRAIijCmVNfiWxqLn8Qyn6PdjRRhc7dZMR7OGuyGkpsN9sMOQPK00H6JvxJkm0
	dll9f6oFKauH9HTBZe5d3fECV2PdRL+/TigRgt+vAjIwaA7/1q4kP7PK921eJ41mI1+pU0RWET+
	lN/a+0ZY3RSiJZ+jG1yL+bk6FeFP63uJMvL9PozcV+mdh+uLob9ADYYPoa7ftWug3LUjP7EEOQr
	j3Kx5RD3Y0mNQZgkyHgcPSRR5a7jyoYu7PkyvZkJPx+Dv5CpFUyAcpVaR5qQ7LzG+dBGmss8xPd
	HhgONpWoZMHv3RgGmEP67q+UQMrgolmoX4cZb/lbdgcFfprIiMrGGgHPtjjrjng+7x6waL7IoMG
	DOFqrmF9AGanvAhbpDmsM4UHtNms89niHyQ+d3e6xIMj3TJmnGJAGMQlqFbA7+vNqsRURl+kJrT
	Ho6qrTeeR+mz+hx0H4ix8mqeTb9K8oJ9MhT0saw3i6PbE8bMHafwwkNbelheyjUusrL2hoZ+4Bx
	CiOq+vS42TR8dpkvMuKEMoLOVAh659A/21UmlbPfo0htDQdi7ZhxwnZFZPQOfLCDniACztjAw1R
	uhMxHGOIdjeZK01hFmIFKOYOzZbM2yppNd5PDTL8=
X-Received: by 2002:a05:6820:c746:b0:71a:eb63:f39e with SMTP id 006d021491bc7-73ac69620dfmr19248806eaf.62.1798743627901;
        Thu, 31 Dec 2026 11:00:27 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on creation
Date: Thu, 31 Dec 2026 13:00:21 -0600
Message-ID: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 2397c70f7645, which is new in 7.5, SELinux and AppArmor
policies that allow creating user namespaces can still stop them from
mapping uid 0. In Fedora, the lightdm login screen is gone because of it.

v3:
- Revert the two commits, as suggested by Paul, instead of skipping the
  check in SELinux and AppArmor.
v2: https://lore.kernel.org/all/20261230130025.11225-1-danishkhateeb03@gmail.com/
v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/

Mickaël: this means that denying CAP_SETFCAP with Landlock no longer stops
a task from mapping uid 0 in a namespace it creates.

2397c70f7645 is marked for stable, but no stable tree has it yet.

Danish Khateeb (2):
  Revert "userns: security: Inform LSMs of capability check during
    userns creation"
  Revert "userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid
    0"

 include/linux/security.h       | 2 --
 include/linux/user_namespace.h | 5 ++---
 kernel/user_namespace.c        | 9 +--------
 3 files changed, 3 insertions(+), 13 deletions(-)


base-commit: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
-- 
2.56.1

