Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941710;
	b=etnj7UB29+U9tbNRyuMJbQuRT/3WPnvqcBmx+F3JXd0IoP56hX5URhhNfolkqb4iLxgu
	 faMBSQoTFNMrEVmqsNld5TsDBW1q8DETT5XDElKTbUCJQQrytQVyeDFjF9ndgV4lTuZ8o
	 Q+cBhp0YRa6x0qf+Musev8KCSIN+H1YQapejrMpA6r56b67Pmz08n+L1m8Az0qx1eXgoQ
	 lugmZTmKT49DS/Hxg9ZhoVscuD1eTTP0qCXX04G3cZgFQU9EvDVydCxN+NXjnfPJlqAHg
	 e56g0ysbcTU31sCUMca9vm+5mBd4pB3MGPhQJJToiNQMuVpPzO10355Hv0fgeGECQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941710;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YXzP1spwJlDZYCUHmqUTTrjpOfwIOzPUXjEFfDWOzes=;
	b=AXNdvpj012p+wXTfdautn2gmmRMUi8j3YI1nsOT6evNE2oZgLrv17/7bPYXco6O29OKc
	 p6oFn0S4pZvas6IXoq/YVaFy48wkWVkNYPSz1XgeKX6UWzqW9xVq6MBCGOLXBtJ5AxBOP
	 PTm9r9LNvYFS6pMICxQEjcTVNh9j7yCZ+OqckDP/77XNLomwgvW+Kx8IzoHyO+FoDZsq9
	 6XYggaNNDozk8H7Y+UGw5RqPEaezp9F4VKFVL0ui1h4hl/mvcrpFYJmlhV813fssYW6qj
	 Q0sjHpkVQ9tYVyVJd701fvVj0UGFRBpfTopxFId7bqriuVEIxki0sWnkUN+ljwBJ2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=VFJnWZHP;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05123606A325;
	Thu, 10 Dec 2026 22:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05123606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=VFJnWZHP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796941700;
	bh=QKkwSLRYIH15tdsXrWtCZ9FTXtcxKoPl2vMeDgfXQ/U=;
	h=From:Subject:Date:To:Cc:From;
	b=VFJnWZHPkVZBviH0Cit7Ozmem2LXfD79ADiaYGx17CTrBi/GoftQchiqxeCCXE8H7
	 PPnN868hmsEAvWN7ATS4Xu/YA1x7Lt5ab1sDup8lsUmTsBeqJE9aH3RKNY2aMlwABB
	 WrB2V7x+fMYUp8uyRrUnSY1nuuUNf8cdOzGRMnBs=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Subject: [PATCH 0/2] pidfs: Add assertions about historical versions of
 struct pidfd_info
Date: Thu, 10 Dec 2026 23:28:13 +0100
Message-Id: <20261210-pidfd_info-assert-v1-0-ec2389ca24a2@weissschuh.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrDVp6y9xFREpnTIWJR1EIu6uW
 H6L9y5gDIQMdXJBwIOYFh+h0gSGyfgRBdlo0FKXSispVrLOduTdIgzHeBMF5plxssJSS4jdGtD
 R+T2b9jfv/YzD9o7gvh//JG9ZdQAAAA==
X-Change-ID: 20261210-pidfd_info-assert-5e43af07e620
To: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Emanuele Rocca <emanuele.rocca@arm.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796941700; l=953;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=QKkwSLRYIH15tdsXrWtCZ9FTXtcxKoPl2vMeDgfXQ/U=;
 b=ywMN8JMsnTmTlTs9g7BFnTaGi708DYH8e3ztJc+SlAO0QaPiEK9zPWWp0DrrYAnBTwjwvS+0h
 pJFj0xduWzOAa5k4FSXkB8I9Vk3RTaz6g2+yKmg82saOCYR1lJ+HRJZ
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

The compatibility machinery around struct pidfd_info only allow the
addition of new fields at the end of the struct. Any changes in the
middle of the struct will result in garbage data in the fields after
the change.  Currently this is not enforced in code.

The invariant was broken before in commit 701f7f4fbabb ("pidfds: add
coredump_code field to pidfd_info"), breaking the supported_mask field.

Add more assertions which will catch such modifications.

Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
Thomas Weißschuh (2):
      pidfs: Move the struct pidfd_info assertion to the toplevel
      pidfs: Add assertions about historical versions of struct pidfd_info

 fs/pidfs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
---
base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
change-id: 20261210-pidfd_info-assert-5e43af07e620

Best regards,
--  
Thomas Weißschuh <linux@weissschuh.net>

