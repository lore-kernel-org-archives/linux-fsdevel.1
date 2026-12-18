Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566740;
	b=evdKx5iC35/8TjEubL6kIjmyp0tGUSkUZNgw5UCwa/4LjgTdPw4PE6u7oFbW+Fm5TDBn
	 W1b3AP/Ddx+Y1BXqq4qR4gXHDitrNc5vik2a3AojJV/SafI9mTCrhta4pgOteOSKPatv3
	 q0TLJTwagsGcHsDnHSpQYXxoKmXZ7jBoLpZSCGYPpCyAQtwjUEI7L8o0X7HKWXeABX3gd
	 KKIpDPzi6I2Xah8YOh+rWDrb/lukl2btj/lzntIK2hQP+eC2WNQ3r3GnCuyeX1fvpDVbL
	 c4eI+PlzwSxj8oDfQweF5RSY5ISoJACh+2agFV0l7FaF1mXQyXNIHpVr980d9W7mCxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ck7uiE7AjsFFKO+JfcM+Lo1mm/aY07oRkptRvFP73k=;
	b=pro6Z+ZuSawZ2STf3fQMtdEfGf0X0yAK8MwwDod2Xi3FwcHxoYIQQ6Axe7pD8P1o03MN
	 AoM5/MBS4R6L1AGtjgBiHZq58YuHdzU7nQznZjeC5XXmVp78ZnndOBkNEcpy/Y7DQG3Uq
	 sPvl4jufr4R67MEEj7spzgsgQa4tKopvRbzabVB+ULpUh/bBwJXfwGvpCijlhMbh3WGjd
	 AC1K74H69hy9tdDGVN1M9ZO1juuCJ74ZgDSZhA+YN6MELxmlxXxafitXnKRJjXJA3d+fo
	 qU0Qvalwp0yNzkq8YWIVPcAbtLoFMKuUz6EIvKQnr9ChlrmP7MFCKfpIgGfGbn1X1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkG0SXSq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A8A606A31D
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 04:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lkG0SXSq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6451F000D9;
	Fri, 18 Dec 2026 04:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797566740;
	bh=0ck7uiE7AjsFFKO+JfcM+Lo1mm/aY07oRkptRvFP73k=;
	h=From:To:Cc:Subject:Date;
	b=lkG0SXSq/3K3ZMSroNYkNQo+wx6CmNOAXO798W5BLkMHEN+Un9tKSVSeJADDmYf8g
	 e5bgKRFqwSkcYlQpVNn1zfSfcnz1XZ4RY9+gec6bEnQioRur1Dkc0umdf+Tumi/CUL
	 ijIEOgjiBJDqZkcsjwpHCLD6odtHRMsI+uLTLvY8Mc3X0M6QeKu+TTwoUlQ0HB1if5
	 Rb5OcVSLlX/YvSVNgOHGaJuz2Zjqj5uw7TgrrXHvCp+vnf6+p9x21+D7n5gHdXOQvw
	 7vDTgtmjsB82LYwwHJ21UqCdo0DlVC9ujVVm9fV9J2yUX3d7LWuh4ii5eh5/aeyZqD
	 erUmzfMxIduMg==
From: Damien Le Moal <dlemoal@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org
Subject: [GIT PULL] zonefs changes for 7.5-rc1
Date: Fri, 18 Dec 2026 13:05:37 +0900
Message-ID: <20261218040537.99154-1-dlemoal@kernel.org>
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

Linus,

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/dlemoal/zonefs tags/zonefs-7.5-rc1

for you to fetch changes up to b7312264fc85547684a4bff1b1c03cbb616f7f96:

  zonefs: show explicit-open option in zonefs_show_options() (2026-12-15 16:22:54 +0900)

----------------------------------------------------------------
zonefs changes for 7.5-rc1

 - Enable support for FS_IOC_GETFSUUID (Johannes)
 - Fix to preserve the current mount options on remount (Yifang)
 - Add missing mount option in .show_options operation (me)

----------------------------------------------------------------
Damien Le Moal (1):
      zonefs: show explicit-open option in zonefs_show_options()

Johannes Thumshirn (1):
      zonefs: set filesystem UUID in super block

Yifan Feng (1):
      zonefs: keep the current mount options on remount

 fs/zonefs/super.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)
