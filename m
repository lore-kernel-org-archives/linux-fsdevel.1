Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892207;
	b=CS4SgMkIa560IXNnymn1x/III+eOURmSu+OUhRcXEVtF2i8mA4gt8PJMS3ns5XCgkiry
	 W5Cr3pP0xZKdpgBwQFlV2vTiksxATiauCJD1XzO2tv0xAWh0Pp/b7mfzNKEtsQN+MMyJu
	 4JkkpFiqdb/uki4DdYZUAe+cjWNYC/k8cjBvxuoys8zmS5CBt4INEAheEUPjg1j6uAW+o
	 jrOLEcTdpHOz0jeTAKhVzRBcBF8LS7G0GzQvSWSbijUXXn+tDoXgOIdDTKmvTJyF96ZgA
	 y+7wxV1CXqJurpRv1TVDm/tkerpuNm5UvBq+xIbOELT5mTuqDOA7aW1Ncw8IiRssW9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892207;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1ucFm4CE4tooImRq+aNbl4vycGBHvLFRr0npoAuu5Lk=;
	b=V+iGsLSVEK/v31R7+YWs2WngKLkKkgOL8Fd2LzXRMktYyTNuY5gAmJ9IuywNZ4YxBVIA
	 iHE6kf+L0pxNGNDZJN5UYcvTTmgTxW30M7BHj140o9H+BYTbvW8lkfT//wT1UiBOORBqm
	 3wD7g/5/GJN87KpISDlMLGCeypZfUiYK+EzW6doF0PJ648TAahxZWW3nV2N8fh741JOA5
	 1ozEI4SeZzRSOO8IzaNHy8/KhG6aCS2popY3zQlUuPV8OqUqSjt5mv9K0QMQIpXBip88s
	 zZaVvtWV7twUPomalrBA3VvNc+BJMpk2zkJlfyiWeLNb3babXCP7ul/kV4UQnoBCv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMmXiTtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EB6606A338
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMmXiTtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CE5F1F000D9;
	Mon, 21 Dec 2026 22:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892206;
	bh=1ucFm4CE4tooImRq+aNbl4vycGBHvLFRr0npoAuu5Lk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RMmXiTtdYKg8ENNB5qOu2zLRtpJwh4L2spELqdFOgaLIDI5/XM/bBM88IXZSisOB0
	 06IxfMBW5ojufrZLgG5FPZ7n14iYfVH+YuVgeJO9oG5+ByAqjG0urRJXbJqx8tZGRd
	 GQPCA+Iv+LEHL8f6qg5Zakvtk3XLL4IQXjLZXMN+mdyjl2VNMJKdpNAcRZb1KGZKxX
	 Zu9Dng0xtzse9TmCnbq4mvxmgxILDeYYLn1DbvcGsFQKXo+tPj0g+fIwy5oNWNF59y
	 WOx2MafxGp8eWMWoOYS4AMsGcDiaWIZj8U9lVck0RN1pTnYcKSn0kqiBCjaMOw1p5D
	 AadSpRGQHNHMQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:42 +0100
Subject: [PATCH RFC 23/30] ovl: freeze the reference count in
 ovl_lookup_positive_unlocked()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-work-dentry-atomic-v1-23-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1215; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ZcUd22XzlxfNdFpv5ETyJiIzPwDD34v0iKvPxgptzLI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKagPY+oQFwXImFVGLBe21kZme0g0WAeZPpHLv
 YlKjN8qdrOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymoDwAKCRCOsFbVPuyx
 LQfaD/90M+ujmNgOGu70GRZoM9DkUMMPgTGk1BlC5netxJAmNXa25opOXBGsSjxmsU/rLiqJkUa
 kWimPMh+6dG+gD4rl0fG1PovEhb/+EzE4cobJdTD8EcWRvZmVcDZ/W7ypJhosFt1Oe6YmxAZjtp
 AlhL047Iyj30wRrQyPxWCTm8laNvxTfpzlydro30K/SSmCHdLFr4LcpLWwf20AX7flT6NFtRmpS
 JV9l4d0SjiWJXUk6xhD83WrTygP0o/rWJ/fj0qpZYby0GmNE+XHWr6oKZOByMo4LKFhKC7ssnFh
 zur13v/FGmRSedfd94zZacIMLQYsJBQBxa3R7C/bYbK87Zg8FvYNp2jTcWKQGQRkSMT22dqZ8l6
 mfoG/mRopNXXbnt+kppuvPuv0dbN/AMZXhR3Lg+Nhw6yLiAI8zRKoNAsnptWswGF3/Zr0B0DB5w
 7AhxdE0uf112EYl9bvbQHFhuDWrkP28Bn8YjHUUbD7TETulLKQJ8rhhhV71S8xS+7PF9ROiH+WU
 8kDlVReD7IDzzFgZr/NQtZjanlEKOZRzQE9hkdfYGznAPboVq3muSiW5gL+qrXlbEfP7OVKDfga
 EyWrJBuJZpPQxPJzrZZg5V5+5sm/iYrqB7N3BlDR1FWSQPwvsmXNH6tLIml8SLLAHW3YsqYz6r7
 5jBtr9dkfJmdF8Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ovl_lookup_positive_unlocked() unhashes a negative dentry if its caller
holds the only reference to it. It checks the count again with ->d_lock
held so that nobody can take a reference in between the check and the
unhashing.

Use d_lock_frozen() and d_unlock_frozen() to say so. Freezing the count
doesn't do anything yet.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/overlayfs/namei.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index d98e04b13956..96ed66b17e56 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -219,11 +219,10 @@ static struct dentry *ovl_lookup_positive_unlocked(struct ovl_lookup_data *d,
 
 	if (!IS_ERR(ret) && d_flags_negative(smp_load_acquire(&ret->d_flags))) {
 		if (drop_negative && d_count(ret) == 1) {
-			spin_lock(&ret->d_lock);
 			/* Recheck condition under lock */
-			if (d_is_negative(ret) && d_count(ret) == 1)
+			if (d_lock_frozen(ret) == 1 && d_is_negative(ret))
 				__d_drop(ret);
-			spin_unlock(&ret->d_lock);
+			d_unlock_frozen(ret);
 		}
 		dput(ret);
 		ret = ERR_PTR(-ENOENT);

-- 
2.53.0

