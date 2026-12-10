Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940861;
	b=DWzLJ/vlj1nI07U26DgFg3uShN90o8OJBzL7rCYjsNArrj7uOVAqcwS9Fg33DBIsm2lg
	 x5UW1Swt7Z2awhsM2+kpfrxAY1XkABep0PMgWwPIEN7IrcqJaarrj5f5UhqBnNji1vmuG
	 rKU0Bu8EDGZo9lY3V292kOw8wUG5Mj2gBhc4vQjBSKkBAwWlNgZo90npKlx0pblHsgVUG
	 zwJPjHHJqiL4+mhPwDU36b4gc4gTmrZHiof0PLGyBk/IM4+I9agDcm8iSScYZz3YTRL65
	 o8+D1gtQ7dQimJBMgw6rvkkd0ifrijwDX3hOBCJUYbJjJNAPUd/qaLPY5wCGlaMgACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=TFhSRQSk4PxeNUFRwRZjKXTFtYDsS9fE9oSZ3Sd/B2s=;
	b=sxR58Pa/6ojuddI0sO3iBWDAYoQDywqLAJnfuebBSQjiicwJ9M+ldIVrvKC/L88Ofz04
	 v7RfTx1IVlF22Ja4v48t/dQLYvb0EUWC50jfbyte9BJPOcXzxfElkHtmBYwLB4rYCe+In
	 oLNZoAtZYxBFKyoW6cTbBfUUAPSshCOnDLipzCRwSkW0NSu6Kk0EeUC37anhTJwJyTxlQ
	 F2PL1abX0NaphXBOSuJznXLQhhfm4s/rnmkquSd+vY+I66JQSSRN6hhTxVfrmHuTEs43Y
	 FDvOd2i/tH0MM77w1qcnZwgGVf8ilLsMbCsL/trnwUtA1NN7bMPlkuDGPRFGTmA8UXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEgLnGd9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758CC606A329
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 22:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VEgLnGd9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0A41F00A04;
	Thu, 10 Dec 2026 22:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940861;
	bh=TFhSRQSk4PxeNUFRwRZjKXTFtYDsS9fE9oSZ3Sd/B2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VEgLnGd9TUfVJzX8kj56uQAxFQTtgKLWwB6bIPgg/Bemc69emb9tWQ05RoKlffqOt
	 U73qWQzCpSeD/TA25ou4SzYEkUREB0WvInaQmM47co4XioO4L4glokMFpbuIynYPUV
	 V9CCZAL/EpZXpv7g66HlYLqPo/UZd6J/kC0eAj93xupe3zjE3OFpVrKaDKmFR/1Aek
	 e2qCbYFa4rscT1sUGSBCbDjex3+nPpVqDPrIxkP55fN12wG31TrlINIT7LYLaahvUi
	 PxO6fZlxT8H/Niko61bZR+bGowOHSH3rBeQdn+vMo1wHbo1iXL+R2rTiCue2bqad89
	 WpZAoHvuEW1+Q==
From: Christian Brauner <brauner@kernel.org>
To: Michael Greenberg <michael@greenberg.science>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	mgreenbe@stevens.edu
Subject: Re: [PATCH] namei: don't count symlinks twice when a lookup restarts
Date: Thu, 10 Dec 2026 23:14:02 +0100
Message-ID: <20261210-bedanken-wallung-kanal-f86a8a33b3c8@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87zeuz5o4j.fsf@hippogriff>
References: <87zeuz5o4j.fsf@hippogriff>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361; i=brauner@kernel.org; h=from:subject:message-id; bh=1M7QERYKv0NYaZoFlweCklULEK5qz9YlMhjYtUjv4Zc=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGyQ2ti24DRMegfKHTP3/qWTW1A4dHnDntVH3n aABcE37Px2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxskNgAKCRCOsFbVPuyx LQT9EAC7xOjxg/uzN1V2S4Vd7rrA97ODSBxP/pYsXhhXgwDu2xZ7sbdPjZFVgSDXxqw9q5pMhD3 igNi4nBrfvk8zq6Njf+KLBxTM6U8qwds2Jw63IlzJnk1OLmBGVuy0UtjLeUMe/q2RZ5JHPbTBD/ nMUHqv0QHabRr/ISaZQ9NUc4WNM4fMUGoOEaWi0sehNRbW7z2SY7q2uaWi+CRd1cflSKQXSwapo ahsy6yjPO5p6xWxseSVvOqs9pJ+uyZ/bjWOUcXeecKKnmHJah4xne3Z618Vg/5HgPapTElGTPeG zj+siM08efBWX1eJ/EST8kXRJO3HyV4moz5Bapbux5PeocBnARuYyES5+TMRtnqz4/V5An6LkSp 9bWed05i7PGXGcvgDJHfeW8Jdw0U8Iop5m7wJjPqBSbi9jpr5SiD28bSluCrLIq/tK6kOx0uefC Dthxx12ROAyVNSSlWEcOip0GFjkYKbRKw8rP/a7n8r43fjKNPOVL1ZiLgmDBD06TrHlCRURL2pd 3nPucNNTt78NZHzeOX1q5Fh75C5qRVtN//gxv9TtYUjp0uqUPCnypKhyqg3Jinrs9oOoPNxaapN j6OaHkRMv501fIIga1dF975lCnk14L00QOheTzFU/vqp0KgRkyiIC7e/1CYVb6hqp0fWZKPzZmZ /zQlHa01bc
 deKvQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Mon, 23 Nov 2026 14:44:28 -0500, Michael Greenberg wrote:
> Since commit 2788cc47f459 ("Don't reset ->total_link_count on nested
> calls of vfs_path_lookup()"), only set_nameidata() sets
> ->total_link_count, once per lookup. When a walk in RCU mode fails
> with -ECHILD, filename_lookup(), __filename_parentat(), do_file_open()
> and do_file_open_root() retry it in ref-walk mode with the same
> nameidata, and the retry re-counts every link the abandoned walk had
> already followed. The LOOKUP_REVAL retry after -ESTALE does the same.
> 
> [...]

I added comments.

---

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/1] namei: don't count symlinks twice when a lookup restarts
      https://git.kernel.org/vfs/vfs/c/39b7a9f58130
