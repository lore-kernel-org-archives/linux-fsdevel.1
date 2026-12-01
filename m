Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128675;
	b=Z3QcliL30NEVOKp2i+RR4Kryh3RY2CcaizDto+Dc0szBErbHmlCK1bbM/ITiVwhOWzY4
	 vYxAdCWa7g28n4YfnQU+Cx/mu2EoJcgoBy7uixU+8+tKTOxbiY7+DRKOc2z3To+JAlSW0
	 gSMowS1/fglD7whQknq8Vlh/BXmIt8Tns1vf/Qg1K8HzRfHpc3B4CtnS2a+4nMDpBDVEL
	 EgTf7ybIRqdxr2mLW85Bo0GWdZ3bwzBKyq8YVYecoSG+FkFKLXppYmqA6KeVLregZYKtu
	 x2GRnbwpfo16g8bgkj/kn8WoVphywxlGnaAniHD3v1Gjv/oYxWN7P7G/MAJd0CKe+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128675;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4pDPlCg2seHqWkZlbTJ87ed/Wr4GbnLtBQm89lOzkMQ=;
	b=1NWcFr4tc8Ay3DPQhMf0mweiMPCBY0MiVU6l3jwCmHHFiWtdNQhNTkKYr8g5xmEGfXql
	 Pvkh1EEfyQWX7Y+VjUxpNqxwI7nyzfRVb2CDp+nsKr+cv0cb5iSSFXePxDMYgCnAOQiBh
	 s2WhyHwN2uo+YIVoqsRdc4IeQpo4r057cNzbwNTN9Wd28K/QyXHidGkHX3VpZQ7hFv8Tj
	 kgvFNj07SLKw2Rpz5gqt3Zhp+7WgIBhHu/udVIy4ruiHPK4Pz5iRqYf7em2fJ4qzBq3+d
	 9p6A8KDtZAhWoyKBStyqwHfCsmP8jE5ePbXRz1KbaKiNgAOpUKUfHbwVsEFuQg2vAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqFDYCtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6C6606A32C;
	Tue,  1 Dec 2026 12:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqFDYCtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9F8B1F00893;
	Tue,  1 Dec 2026 12:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128675;
	bh=4pDPlCg2seHqWkZlbTJ87ed/Wr4GbnLtBQm89lOzkMQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iqFDYCtdVR66IEj2nybcU3WRp9nRdwkx5BkYsexPupjq5Gexpu0992mXZ6RgZQxSQ
	 upST7/CRFNZ+CmkkFcgUONUE2iydKXrE+QS3AcFtYxzjq47DNdcjJFJJhisodUXxiF
	 H5sGepyuOXuxryVY00WdcA2GBiJSKC+Jgwc0XOa3dZoa/mjAJkGhYNWAzmhp+rZMLL
	 pPYQGoYYaV2f6Ime4wOcUenuHR1ppHG4jsfWrZxMZkEPD2gJjlK1bMHqFpqC2nepCs
	 vjZxAmSX+Macgdt5G7HTApJsgGKZ2aMlXLZ7xpFOg24qjdvbF8SCTgIgtdGDzU4pBd
	 gb+OwEBd5ysRg==
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 01 Dec 2026 13:37:25 +0100
Subject: [PATCH 1/4] user: don't let a chrooted task join a user namespace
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
Message-Id: <20261201-work-mount-empty_mntns_chroot-v1-1-070c96c234bc@kernel.org>
References: <20261201-work-mount-empty_mntns_chroot-v1-0-070c96c234bc@kernel.org>
In-Reply-To: <20261201-work-mount-empty_mntns_chroot-v1-0-070c96c234bc@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, Josef Bacik <josef@toxicpanda.com>, 
 Serge Hallyn <sergeh@kernel.org>, linux-kernel@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 =?utf-8?q?Ozan_A=C4=9Fdepe_=28NullSecurityX=29?= <agdepeozan@gmail.com>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=1793; i=brauner@kernel.org;
 h=from:subject:message-id; bh=OaBEvI+oqv3s1eP/lc/j1FGFKzRFtCoO4TQZtsloVGQ=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTz7Z9eozWxuMH634H1N51SVqpvufy57LOFu9201owWt
 ylhv3t2d5SyMIhxMciKKbI4tJuEyy3nqdhslKkBM4eVCWQIAxenAEykx5nhn9nHh6JnLqTrMVsu
 n/NvdcZfvs4LTHLbdSR9WE82Vh5cKsrIsHjnrY2lEllK0yPX3lBreeUs+5WngqVJPPHYqq2+PXO
 q+AE=
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

create_user_ns() refuses chrooted callers because CAP_SYS_CHROOT in the
new user namespace would let them chroot() their way out. Joining a user
namespace hands out the same capabilities but userns_install() never
checks. So a chrooted task can setns() into any user namespace owned by
its uid, e.g., one an unchrooted process of the same user created, and
escape. It doesn't need any capabilities for that and with pidfds it
doesn't need access to /proc either.

Refuse it unless the caller has CAP_SYS_CHROOT in its current user
namespace. Such a caller can chroot() its way out anyway and this way we
don't break root in a chroot that uses nsenter to join a user namespace.

Fixes: 3151527ee007 ("userns:  Don't allow creation if the user is chrooted")
Cc: stable@vger.kernel.org
Reported-by: Ozan Ağdepe (NullSecurityX) <agdepeozan@gmail.com>
Closes: https://lore.kernel.org/20261121193446.105396-1-agdepeozan@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/user_namespace.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index cd748e1cbacef..5b046195015eb 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -1390,6 +1390,15 @@ static int userns_install(struct nsset *nsset, struct ns_common *ns)
 	if (current->fs->users != 1)
 		return -EINVAL;
 
+	/*
+	 * Joining grants CAP_SYS_CHROOT in @user_ns, which lets a chrooted
+	 * caller leave its chroot. Ask for CAP_SYS_CHROOT in the caller's
+	 * user namespace then, like chroot() does.
+	 */
+	if (current_chrooted() &&
+	    !ns_capable(current_user_ns(), CAP_SYS_CHROOT))
+		return -EPERM;
+
 	if (!ns_capable(user_ns, CAP_SYS_ADMIN))
 		return -EPERM;
 

-- 
2.53.0

