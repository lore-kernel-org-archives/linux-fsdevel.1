Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828001;
	b=1aikxRwn11ezxY6UY7blVahUfXWZGLEshYAfUHJ9IwBHS+wtv0XSicRv49aymKDctkt7
	 kDWW+W/pYW5/zUWkNAdklV5umYNvoe7pvvkXaNHunLBAmH8CXCT+3qdGyjQLzJq5/cZdh
	 rzAWIxoTqqUpX5NaX5Ks53veBehBll3H3l2SqsWvgXC5pDT4ODGr61O/NhzTlh1WOnw+b
	 cap6BzNfqRwELxPD1qynNOaqKq3vBN+1W34rJVCZc2nfzYmQYtNmYTYpC59WjxaQwlsMh
	 PYYfMzY3uAne0dj5PNdYQYrV76qeqPeSm68Y0B59fzkz0WORZEhVrFmu6O+AWzADK1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
	b=i59jqRdprijaEn3fAg0BLyOzzLmy3TQ6qkSE0lFphwSapgZCXP/mFS0Z+Ay9odYSiw7s
	 Cwx+8hNDWHs3eLku7gqBys4wkDfZmqPf236Ml+JRpPAPzF7gH8smoiWQVIUA5ctZN1fxT
	 SXMV3ndbmNtCF6fdw+C3g9cHKD5TGIw6XEHI+Gb2VGwgewMpj1MJwHXLgSU5tdu8aJpWM
	 CAUhhbBJI59Vx8/P424RTT+kZj2lomMIieXpnNiuAKLbvH+x7AUFhIN3cCePSUgeUiwg9
	 LqiOzalQZPfpBzSKp5dLGPrbmTLLZ2nRUApReA59QNFhGKKQPkLtuQJz3PDC/OYKerA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="c/VzUgUj";
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E2C60A2621
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E2C60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c/VzUgUj
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1243703a12.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796828000; x=1797432800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=c/VzUgUjo+N+fzaT34EdnMv9xLj+mAn92Gt7bKNgug8YlawypnnzgdhJfhIAfdY05A
         eDhMYrC6mKXtMUslft8SOp8xNPkRmIFASCYFmPcupPf1Dp3/yD7LEuWJkE00uNblskBI
         9PwM+zB2L5unn0TG8YZG6E9e9pPaGw5MJPj81tdamkmz5QD3Umfrq9XGLBJKjaPaPG/Y
         dgMNeY0hIxDzzKxIs0oF7QwEHbWxaxLzSIKwk2sJF66Rsfp+IMzznLbs/5VDHTp+7o63
         Ihu1Wm5Eznldb/7Sq1bE/fixT+gbtRGSDltVCGONTjO6PdgN1OHTGVTgfm7Pf2eX0C4j
         vaww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828000; x=1797432800;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkykBZSXXKnA9cvCw2WrCpTCRO0HX6rDFuPkc6J9a3c=;
        b=Mfh5d1T09fmSc6pepdQxodeUWfg4WfXabKsRhPKCFDP1OXcPk1itvI+NBF7V+VQPUu
         xQsGlZKsnjwsbgt5fKLAV8wXqdPVzoniNneRvdB+sYEU0ApA2S4oaC+AFLL/yB3E5Vhh
         bVSsNtJu2AuA0DHnOdRnqM+pATnOsgBs6+DGuTmUjCWeL8LdYpRH9ic3WFcpR6T3oS71
         s9e9U6o0Z08yifA+p4/RDQMs/EnZ1JzCgfjRzikqh5V42mxSVXBvlQ0lJLEZ4gY1KFMw
         wZ6eE1hzIrhPutVvuIf3dbHJoHYvvd3ejYY3gBroUoE7LiSvybQ3DMZ4wavF2twBRvXb
         6ZAQ==
X-Forwarded-Encrypted: i=1; AL+hErF0EEIzErBGYJtdnZnsNx/xq4T9IxJFwzSb/f+TKvki31kWp54mS/+uY3RpPDV5Bdt3zFm4texFurcW4a7F@vger.kernel.org
X-Gm-Message-State: AB4q+uGjoqYMcWv7l3qAcEY99KZaReyOWL+2Ishz+daWCnl7ka9x7edu
	9ycWK8VqS4QqykSlno1RQ0pe917lqO7FAmCZw4M5XcyfpWBPhmNTp+cTThJ+lKMTqcRw
X-Gm-Gg: AZFdTZcGom8rP+wEkcTrvttzBotMNzvAl3+d5r4J2uKHDbrv7xqetQGQ1EBXC5w36R2
	LFE4kM2s+ixOOkXS6LOrw1NJG86SXvFciZ6sK9wMiaf0xFVTaXfM8FJSr2Rab19hP373O3hXgko
	eP+6CGawrbDPbx1bD2NccnCNBf/QlK5jcbaz253TaHCCxRUvTau4Pt9lmcZkRH2ZK/HFcJETwvQ
	FyTVxEHnFHjnZbJ7uj6iBjjiGDtBVj9XdKEKZR5BvHY2OLxNRNcfs+lVVLImzNssVvQhGcGf07Z
	8+OA0jB/l26baMken5sEy0gVbbyAojgRc5cjPa0tBiD+O5223qUlacCc8Bzg4Y/PzkXTe0CgVzP
	BIGsc/Tpsz/OEV0tkd9wyXnQD94uafkeO7ZVakyK5k9YO+rwWwC5tn4+Li+dfadxNJK21quzqzB
	3c4wq8/wq7stzgDS7CQln06bQZAsd1n7L9hCiupSpNMgUUxgQ0vcRFf0bvmRyIKMPZOkoPLGyfK
	D3dFvJiDlseb/TQTaRl2xv1t3WeTfii0rhlzWkOI2d1Mrf5MFckw4+I7RRhgh5Ms9f2MUeeLyje
	Ek6TC9HlN1zYRHPuJAzyre70eYeN81Rx8V6MzVCXk9hbY2Nyqb5FCvPXPhXlGu0/ZpfAlC0UTY0
	YD+4=
X-Received: by 2002:a05:6402:234c:b0:6b7:182c:5d4e with SMTP id 4fb4d7f45d1cf-6be5d678f62mr1841086a12.5.1796827999622;
        Wed, 09 Dec 2026 06:53:19 -0800 (PST)
Received: from alex-t14g7.localdomain (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e25416sm780299a12.1.2026.12.09.06.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:18 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: brauner@kernel.org
Cc: josef@toxicpanda.com,
	stgraber@stgraber.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Seth Forshee <sforshee@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Shuah Khan <shuah@kernel.org>,
	"Eric W. Biederman" <ebiederm@xmission.com>,
	Serge Hallyn <serge@hallyn.com>,
	Natasha Klaus <natalie.klaus@runtimeverification.com>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/3] A few user namespace/idmapping fixes
Date: Wed,  9 Dec 2026 15:52:00 +0100
Message-ID: <20261209145227.114323-1-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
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

Dear friends,

In this small patchset I suggest 2 sanity fixes to make sure that we
prevent objects belonging to the user namespace from being owned by
foreign IDs (i.e UID/GID which are not mapped to the user namespace).

Examples of this principle include:
- user namespaces themselves (when user namespace is created we do
                              k{u,g}id_has_mapping() against ns->parent),
- all filesystems (in generic VFS code we have sanity checks failing
		   with EOVERFLOW if uid/gid is not representable in
		   sb->s_user_ns).

Kind regards,
Alex

Alexander Mikhalitsyn (3):
  ipc: refuse ids unmapped in the IPC namespace's user namespace
  fs: refuse IDs unmapped in the filesystem's user namespace on setattr
  selftests/namespaces: add tests for IDs unmapped in the owning user
    namespace

 include/linux/mnt_idmapping.h                 |  16 +-
 ipc/msg.c                                     |   2 +-
 ipc/sem.c                                     |   2 +-
 ipc/shm.c                                     |   2 +-
 ipc/util.c                                    |  35 +-
 ipc/util.h                                    |   3 +-
 tools/testing/selftests/namespaces/.gitignore |   1 +
 tools/testing/selftests/namespaces/Makefile   |   3 +-
 .../selftests/namespaces/unmapped_ids_test.c  | 332 ++++++++++++++++++
 9 files changed, 382 insertions(+), 14 deletions(-)
 create mode 100644 tools/testing/selftests/namespaces/unmapped_ids_test.c

-- 
2.47.3

