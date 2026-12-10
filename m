Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945579;
	b=kzgmJUkmp1s0IioCfiedjjdmje/NSEL4ZCTPi1xgw0mKAj/wjlWbYypTVYtYwgu8bIhd
	 Vo0kJF9n6MXQ2HK8E/MLf0wYj3YsmDLbVZ4LYLA6tm8w5B9ptNrkyr9fdQsyD14jvxtof
	 7wZAQc398v22gcUYLG0jNG4L/KjfFjse4i9wuzYj+7kUTkZCrvRbtSf3gxODq6YdqJxIT
	 iFPtUYjbEDeqq+vyjEl6HZ0Qq3uCUtPhDgo23M9QJD5iAii6P1Ng4BWxtNzQ45gulaTXX
	 oq6w+/nUa2pUOoCsUI36wVt7rgpeeDaPQjaELx/Ou01VS3G9OAJjW4glWTUZ+OVBBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945579;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=OyXQGVWex5HrAYOo3ej8Yktj3hLZB3cfKjtc9A8OhvI=;
	b=dqcWkusD0+LkXCAgNF+RcGcLHQtMafZVCMZgRszka5xAZlARRkxo4mWq/OSsfOZY+/om
	 Dyt15SQS8AWPEX9xN1uerxsgKkixPkBL8KXWHh4P1pY0/6wVXHu1ZGzodl2ycMlz8ypkc
	 hVvh48Y7mtmnyXhG0s42J6buofGdcT3BioVczwHx6s2KwNIvY4etHJKEfIe6CX3rEUMZY
	 hcARvdjCOzeQ2VqcrSziWZaIAqeM0e6UifrjICQmI4/IOWaj96VwQRUqXOI2/eOFVSV6U
	 ZqvFDv2Ueg9oioW7deu1jBwdArgbGovw1RdwxDwm4Mtq3Tl0jUf0lUJwVHAYPszyaQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3bOGevf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842C3606A31A;
	Thu, 10 Dec 2026 23:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3bOGevf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB7A1F0092B;
	Thu, 10 Dec 2026 23:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945579;
	bh=OyXQGVWex5HrAYOo3ej8Yktj3hLZB3cfKjtc9A8OhvI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=n3bOGevfalt+5f+tEwQJ9P0Y1SknCvkCA+YXqQ3k3GSTCazQp5uc7nOOaT6oSAKJC
	 Fa5W1efgih7/7rq+sqi3Qw+3jMxu2xBaHj/jQyXSwxtXviUCgoZoodhyFeud8PJEUo
	 Af9qJaVAnloq8eXX78+7yg43CDLwbma0q5ZjymP/PrTtIkSsniNMkkwo8tr1N9vBbs
	 Fj4VTin3LJ49ibfQRrTC5wVa1qUCCtu6MnZ7Zs0tWsnRPwh+kSFK5lgOnH/JvrcMS7
	 kh7B5Kiib56QTRXomAPkgiF8jfq76HT6HecQS8h8xZ6ETvuSkXRRDqRclRuX2LJ64c
	 PWxVCznuqzATg==
From: Christian Brauner <brauner@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
References: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
Subject: Re: [PATCH 0/2] kernfs: fix two races in __kernfs_new_node()
Message-Id: <20261211-kakadu-tumult-luftig-04f2064714e1@brauner>
Date: Fri, 11 Dec 2026 00:32:55 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Wed, 02 Dec 2026 16:45:13 +0000, Josef Bacik wrote:
> kernfs_find_and_get_node_by_id() can find a node in the idr while
> __kernfs_new_node() is still setting it up, and after its error path has
> freed it.  Patch 1 sets the deactivated bias before the node goes into
> the idr, and patch 2 frees the node with kernfs_free_rcu() on that error
> path.
> 
> Each bug reproduced in QEMU with KASAN, lockdep and kmemleak only with
> added delays, plus a forced failure for patch 2, and the same runs are
> clean with both patches.  kernfs_test and the cgroup test_core,
> test_kill, test_pids and test_freezer selftests pass.
> 
> [...]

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

[1/2] kernfs: deactivate a new node before publishing its id
      https://git.kernel.org/vfs/vfs/c/8046bf58e389
[2/2] kernfs: RCU free a new node that was already in the idr
      https://git.kernel.org/vfs/vfs/c/712fb68bfca4

