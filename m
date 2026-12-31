Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736811;
	b=D/oAiD9RqqdxVQDMJMtGUEcEa47Fj06YZo9e4KmynitYuzvg+5/LaQRrUAD44lhoh/Q8
	 WnMu2qBpPrC8cIU/SA53Lnf/epeDfJImMonv/bxxJvL+SSvGRQkKon58OTUbUh/1qYOjE
	 cu73P1EkBM3Pp+pQnToQ78ttFCYbyhJAaCCYYwv3yjkZ2X2vThkYP+kJpT3bWoZZFi0Bk
	 labeIL9e6kBJ3VvoKYSBYKYuwSDiEdaBGSPcjlGlXCVta9SwzNgFv8oKVeiNVEA2Ngg16
	 2TmaSH5jDGNiAwkN7NUW4WNU2l4Y7UkQ0ZGrZAkXP4Y8XO6h8mYd3EvNi15B39esbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736811;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5bl1Ih0cLF/wMSkZEVsP54v/QHxug8DRsM00NiNrwUU=;
	b=lJBUWJGSkV67kjXDfn4+x1CVlFpMupXJ5eeHTNwy0R7wiWiA8p6nFdYY4p3FJBwGtPBd
	 yGBId9xV9DgUVaewBbMwZhLPDJHv7JvyaBG7E1HugcOq653TaEjuvodmj5h68F3Uw1A9L
	 r9fpxaSnR4SFoArY4QdM4GbC9dw0JukmkeCBM7eoUnnSiSrAhVYe8SlAbTAdZHW1RleGM
	 9QAwZ2RptXkwZRatVPHZ8uilAmzps+LDg3KEbLEdHsGZ8yOkdBSUGxAoR5zidJY3z5EVa
	 E+HQ463qsvkS8P3jmGOQ5eAd6X6T2ZbtvCID2syY4WL+CjaBS1XJEfvl3fK4QSqZv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRzLq6Hh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49BD606A31F;
	Thu, 31 Dec 2026 17:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRzLq6Hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE3CE1F000C4;
	Thu, 31 Dec 2026 17:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736811;
	bh=5bl1Ih0cLF/wMSkZEVsP54v/QHxug8DRsM00NiNrwUU=;
	h=From:Subject:Date:To:Cc;
	b=KRzLq6Hh0Evw8cBcOXefcQ0bTePzfGVXn7qINZy3kJWllnQtw+k2srFuzofbNVYsY
	 ZCrz3VaDr3LwfKCcMlrC6x992G36TOtDv4B/yH/5LO53mHOyGfXAecickvflquWyxd
	 PiGOB4EbuNB3KxSfbvFlewR/zQjung2N2HEXCGGWeZsf1C6f7w10acV8pTDZROSgdZ
	 gYriXNM7eDTGydPA6Hstq/+GArzWPgnKNPo8LbgOAbiWbFYhSH1Hh0O51wNj2n5xaX
	 PblZw5IZp+uMRx1SKH+ODghsabfQ4DoJV/8hNYdMsBD+G4CUukGW6jGKPTTOqYdaDs
	 KYNqY/WeJG7Xw==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/2] ns: fix KCSAN splats when removing namespaces
Date: Thu, 31 Dec 2026 18:06:29 +0100
Message-Id: <20261231-work-nstree-remove_race-v1-0-c1c90ec04116@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQ6CMBAFr0L220YowQSvYozZ1odUQyG7BU0Id
 5fq57y8mZUUEqB0LlYSLEHDGHeoDgX5nuMDJtx3JlvaU2Xr0rxHeZmoSQAjGMYFN2EP0zRtW7o
 OqC3Tbk+CLnx+5cv1zzq7J3zKufxwrDBOOPo+T/OUozwcB9YEoW37Ajg6pMedAAAA
X-Change-ID: 20261230-work-nstree-remove_race-55990bfee32a
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Yi Wen <shicenci@gmail.com>
X-Mailer: b4 0.17-dev-106ec
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mHrqfYj+aPfB0xrNiz37IZh6gxQVObwoOpJdq5+jJ/w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrNouakR5IdUWMMPZXpGKzA4GbrLg/SZbDcVZwk
 vs+YNhB5CaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCazaLmgAKCRCOsFbVPuyx
 Lf66EADDMmnmg5XaCi7VVHsQ1opQXrKu6pq/vfQPeN8ehkiSqzLSWN4mdKehpnYVl0pK+q4t1OC
 n78UbjvAQzZAOO8DG65BJvPnz7lW14pcrsHqoHjGLVpABEhoWvuAKsygBdWYdaHEZxU7nX4cF6N
 GIXmFoFpfV3vyaO9VhhMFhMAIHKv96giVkbUFDj0uEJVBTjRvVql1n+lpgxF4gscmJAU2f1ntj8
 O7FeDGmCD4zvgtadFbbv077/5yQ+wQ4QGlz7I+Wil6PmutTZAI+VlxJOgscB/9G3UgN+9y7BiYH
 snMRtMNSs5BtcB3oJ7BOlOoUZSsCtA3wcFKiDv08yatNVhnM/2L95SKtXkZFMK9ccIcV8RUxVU0
 aa1rlNwegqZ3B3XDUg8aoYahxVPqWa8296WQy9HvTMLz70c/JJ6KN/H6qXWVFnfmoQJD9RFCIJH
 iTSQLbPzU9u/VBNhjqsXEy3pCihXSiBJRmJCy/9muKRqKYiS/0K9oe8VwkIngD7g5G5OPPnXjPy
 kUmHlH1PQSXOx7RDpeelGepJ0+FNeP5xeu6XDt1AHBNMPoBMtwZ8V/nGWduFAIT3lyrS0/G2QvO
 6SUWCsX8KtPoVqUQhkI/NT1qUC/TveFh3ss1KvNaa0EGkNdka4Qp4vpu78yMYqiyLY1gBReZwF4
 S6f39dyuG9HnO/Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Yi Wen reported a data race between the ns_tree_active() check in
mnt_ns_tree_remove() and the removal of another mount namespace.

We do that check without holding ns_tree_lock on purpose and the race is
benign. So the first patch just annotates it.

While looking at this I noticed that the asserts in __ns_tree_remove()
have the same problem. That only matters with CONFIG_DEBUG_VFS=y but it
affects all namespace types. The second patch moves the asserts under
ns_tree_lock.

I can reproduce both splats with the reproducer from the report. They
don't show up anymore with this series. The namespaces, nsfs, and
statmount selftests pass as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (2):
      fs: annotate racy check in mnt_ns_tree_remove()
      nstree: move asserts under ns_tree_lock

 fs/namespace.c  | 7 +++++--
 kernel/nstree.c | 4 ++--
 2 files changed, 7 insertions(+), 4 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-work-nstree-remove_race-55990bfee32a

