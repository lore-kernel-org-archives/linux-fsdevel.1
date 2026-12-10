Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941710;
	b=G+mIENbOCEFaDJr/g6V9GR7SlcobNbMLRgi+8nor7OH5wuKLMvM7zR5xA/ss01mf2kH8
	 FZaAEOF8UENqRt+xiy5m9p6y7wSPmZ5rvo6w8K2eYCyRjLkgXdJ0qUd8czLJIs5sXJGlQ
	 P1B8KnSdjTEcEP0iRLbEhNBKhFXrQ28HhD2pcBFz1reTq/iVj39hD/WfX6giMKO0wSbfj
	 TM+NIXFcyOSVoc8tQx2cwhJ7OGxKGhGglGQe26WaNASqxZPZYV1Pa7X7ytIMn6aXcL8IB
	 W5uZbgahugPOzB8WEcygBKkZSsIwpCfacY/Hp8SquP3r69WofMaS0HpeYJU0ylYH4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941710;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ST9lGU1zQlcXhSNnmJpVOcyPtjIOvbRMQOKp2cIJBbk=;
	b=mNmowwpOmj0C+Tw5dz280rR1fzQiJbflzQeq+o7eqnfKScQv4nSVO0g98ecZgnRU8SXn
	 wVf+iOPTl6kAd5+OebeiP1EOkOqFSaaayW5C0/V2dXXf7/rhq9GfNtaR6v56/zYdNBegy
	 a6VNEo5vieK0W3E6Ucn1BMCESf10SC6cOt8RuBCxRQ9UVnQzhklzfN0AGHlHeqXuL3ZmQ
	 nsI4wnmQsbhmTFupnBHL5otCHNJCebNrVgCjswnRsqcShfSSPNVjA4q4GzTBEH4GZYQ8b
	 Ke3C141wSEedl2iacSGhw5x48rRWBJvKNwRK/op2oEDn2VppSoVlV2kmnY2NoMjIh+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b="o/Ts1u96";
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05156606A327;
	Thu, 10 Dec 2026 22:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05156606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=o/Ts1u96
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796941700;
	bh=PzO9NTZWu6gK6F4JuK56bWLfRRMRb103wCHelB+OD3U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=o/Ts1u96vnXWmQ0D07gH0+nh92z5vEnYlWPbRyWIAhwbT6QAyf3L0GVx9z18VrqpO
	 faikoDZ5bfIVd+MOopY15QdUmeAJsdQqRRXXct8V48eOXydE5ZMaUm0wFHuG4jj9Wd
	 jBcRChJ1nnYKWdajfPTRo5qTd8bDnrrRT+Ju3MTo=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Thu, 10 Dec 2026 23:28:15 +0100
Subject: [PATCH 2/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-pidfd_info-assert-v1-2-ec2389ca24a2@weissschuh.net>
References: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
In-Reply-To: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Emanuele Rocca <emanuele.rocca@arm.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796941700; l=1465;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=PzO9NTZWu6gK6F4JuK56bWLfRRMRb103wCHelB+OD3U=;
 b=zPw6N0/iPi5BtQggVMss+Zf5Jurp/OZ1V56f8WiBIfPrjj4k88UUp6wO/5Mf1JHfuwAZvqJQg
 Yvxrr6Xa7keAQ92StDYIz6ZU0xQDptdCeuW4MDRtwyhuDSkAZ1Pal3A
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The compatibility machinery around struct pidfd_info only allows the
addition of new fields at the end of the struct. Any changes in the
middle of the struct will result in garbage data in the fields after
the change. Currently this is not enforced in code.

The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
coredump_code field to pidfd_info"), breaking the supported_mask field.

Add more assertions which will catch such illegal modifications.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>

---
I don't have an affected program and as nobody else seems to have
complained. The code should probably stay as it is.
---
 fs/pidfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/pidfs.c b/fs/pidfs.c
index e2896dceef75..65399fc713c8 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -369,6 +369,10 @@ static bool pidfs_task_owns_pid(struct task_struct *task, struct pid *pid)
 }
 
 static_assert(sizeof(struct pidfd_info) == PIDFD_INFO_SIZE_VER3);
+static_assert(offsetofend(struct pidfd_info, exit_code)		== PIDFD_INFO_SIZE_VER0);
+static_assert(offsetofend(struct pidfd_info, coredump_signal)	== PIDFD_INFO_SIZE_VER1);
+static_assert(offsetofend(struct pidfd_info, coredump_pad)	== PIDFD_INFO_SIZE_VER2);
+static_assert(offsetofend(struct pidfd_info, supported_mask)	== PIDFD_INFO_SIZE_VER3);
 
 static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 {

-- 
2.56.1

