Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892141;
	b=C98G34qG43uwAtzFuHONUye6u3x75diKqEeGB6/N3knUN5Cs9Au13RC8gNZwU2Vjad1O
	 24PR8Id14MYKK7zs3iDjkafu/biR6F5ooWJuVYWiKHajA+lORz2YmUZ+3mK3b1BjFttfQ
	 WiBYoJ+wlWValOAGh+klgZ1/ZsOA3QjUON2kdq5CALEoWWUhNlr/3LMWYi+Y/8rWQOuo7
	 ekADc8p5Z3N1+iLqT+jVddkcwEArq09qJ8keq0wS8/SvfzuoHaNrMtDSE3EXEvebO72Xp
	 lwcyCl6K62wK15ibNS+QEb5NzDLu5lQK5PNnd5MdYbKGeH42hJC41Gi3D5mpUtmdUrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892141;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vZ+gOUyaalkBaNYw6XIOul89CS6UEJBkJX149EobpAA=;
	b=2q8OZbKwdcgZUXsBnlCKUtRIV3k8oiXtL84vSZFl6rSyvLMLAcCx8u42FWydKJflLUI/
	 OzyP4m/iFFkxJb7gD78ESNfHAGSm8/LeU5+7yKyT87yT7A/5iq4uqe0fYZWqqbtVz0YtX
	 X2vRhEYTgmmY0XYhQcuULgEPJChhQTvLa/ZrnjpBoN4RRzbpgfCMi9i9uRMmRdfnd6IcV
	 gLEdPMGj0yIQI1qAMrw7ep+fJMYNuSS2Ztf7o/oQrRyAJhCmCYIUGUS4HVcIQwfTXFvW3
	 V4Qs7zeSm3qCw7FvzRfYHJZTzUCcypOIzwYJrTTdq9Oh/uyYXbw9BqBJDbyjGYqfeHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9eSQs1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7CD606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 22:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9eSQs1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 432DE1F000DC;
	Mon, 21 Dec 2026 22:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892140;
	bh=vZ+gOUyaalkBaNYw6XIOul89CS6UEJBkJX149EobpAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A9eSQs1KRk1j5c4xSxmymuDa/jr7fQt0KUNk1VnjgkowmrqYwNvOMfAy1J/rWhUQT
	 lo6wZx8kCgiWiT12ucqRs7ZLa+bPwtfyy9QqZBMtmJnpXEUJFR5N9HWgOvpx5aF4Im
	 9ykYuzGu1RfYE5dAgjLFG/T9zkLo7DxWLCKz2DyLFd86ga/7A2m+eqASabGBSE4UHm
	 h2nkm9agDYcfocd8ZcNwxgmMNCYyqjjiNiIGA+IxYh6COHepBcptHxoewP8Sb5Ayry
	 f3YBjUCpVoY8sjdEjmnLtBWmfFJBHvx9896g9Hff3V+Obr+w73X5O/ph50gv0NXZzb
	 yMbgDS2iGvImA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 21 Dec 2026 23:26:22 +0100
Subject: [PATCH RFC 03/30] cgroup: update outdated comment about d_fsdata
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
Message-Id: <20261221-work-dentry-atomic-v1-3-77c8f9faa3e1@kernel.org>
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
In-Reply-To: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+zfUjIWQjHdfM3wx1Y8NvN1gfgH5kXOp/N2lgG5UFCs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKaft41qSKiBKCQX7OngfCJu3eVfyvAeQbuG1D
 ggg9Ct0QUKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaymn7QAKCRCOsFbVPuyx
 LRPqD/9GpUZwEHF51hinqSXi0BDlFVijhkJxHibnmko1rv0qTgbsl3yWgtvLVRAcQWQMtjTx/ZM
 jF31Ks5UBO0jQ/ISdl5VW4MS7fngnINcfQeK/XqKCBxLWT9iWX89nErAqRpY3OB33wieU4EKYxk
 MKhOt+a89P0wo7MnJ6Q9QxozDopN3x3k6TIm/UscEDLUEFDQNKMGkUKudT5M3QHu1y+2VPeysZ9
 qQbOSTXPU83TSjhPSpwO3LbIz7WQ71FD5B201LYAJgI5wWYNjlzsL8YrTRLs+O0VrPWdHmbO0QZ
 erIi3im1+k5QulQYAqCaoi9nVc1FM6bCCqYfSdWFr/wBeMoD0CaV+r9gnVffD0KLT3YD/vibqJA
 uPxHfPBYuMFOrOtfO1Sx2PhSG0crSBzD13oP6ffIieRyNvNZ6wNIACARoYkJl+RvsMDg+VyNoKe
 32uRJ7QviKDqVwzFsRHK9/gXNNII3c28glagKt4tLgNCGexi4l9N5hPgt8rH/CXBnkRW77kcVyJ
 JY8QUaX8NLwS016166I8BRe3uqjvlIuJG+GV7w1/imh2WhVAjVLj1T7p/bhcb/QU6ENJrpPJl0D
 Q7T7f5WAXxb0aetWjV221i50swS6jsLjSd2IlU+ISfSvwxbNK5Xt0gsJNWnhwT8syeSTYxsgD/1
 luwWjukajtNOhwQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The cgroup and the cftype of a cgroup file haven't been kept in d_fsdata
since cgroup was converted to kernfs. They are found through the kernfs
node of the file. Update the comment so nobody goes looking for them in
d_fsdata which kernfs now uses for the directory revision.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/cgroup-defs.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index cbfe8937647c..f5718c1322ba 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -700,8 +700,10 @@ struct cgroup_root {
  * struct cftype: handler definitions for cgroup control files
  *
  * When reading/writing to a file:
- *	- the cgroup to use is file->f_path.dentry->d_parent->d_fsdata
- *	- the 'cftype' of the file is file->f_path.dentry->d_fsdata
+ *	- the cgroup to use is the ->priv of the parent of the file's
+ *	  kernfs node
+ *	- the 'cftype' of the file is the ->priv of the file's kernfs node,
+ *	  see of_cft()
  */
 struct cftype {
 	/*

-- 
2.53.0

