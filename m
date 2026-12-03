Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325928;
	b=rce7XLwsSzUgg4h4cwnQcOr+6awE1O7bL4+sYpD0E/3vW8UY/hujHvZamGyrCMNE/msj
	 bkAyBl+1jpTYGvHyx8+K4kpEvr7pnceK7oI3OI9J0SaiMQcbrBT0Xp49xt2kGG1S4qj7O
	 Tg19VIrP1yHZqsT6pxVzRyha6sFRJxPtg0yhqFQW1AkyAFig7MlUXt38MLdcozHJYppiP
	 9V1uoemrWSdIyt569522PuArp0eeYjHuRQMQZtFOq+5WQPPl3l+PLwqb3fk9H25Z3D23g
	 euoq2H/tHLp7cQK4Sv2A9suDt64uUqsBVY2EwEwg8pOfF+az55DiuVYIqdAumgPr6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325928;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D0tS+cDo0F7TwMJt733Y3yEKpOs3fVtzeT4j622naM4=;
	b=2JENZfzI0IuecJvuOPG3wkwky2VR9HB1pXYkTEqn3NNDVdg4Ts0rGSHYavjuvq6Opd1Y
	 LjPF+jGuty9DMaBnf76+fBqfV2s5mXuCSIwkSm9nBmIyvBoB47s4wVMbp+0g4uZxxz3Rn
	 imqauy7C8hEdGdi1ntqzrs/UhJYBu3DhjolHuOX/7l+jkbsfm8Lw/ohGavcKb35/WNe2C
	 3Jn3fsLrLaDellM7Vf3uhC1inFd5CPn3f2GR9uLqWwPtgC7bfYixrsi78T3QUjjMhXn8y
	 RYY0cdTgpRB8uSD0a0bGIcyPkvL/BemyEIMuMGJEMi5qly82BGQr+g2yZyBOd5BPDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbcnIjvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA83606A683;
	Thu,  3 Dec 2026 19:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbcnIjvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71E721F000C2;
	Thu,  3 Dec 2026 19:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325927;
	bh=D0tS+cDo0F7TwMJt733Y3yEKpOs3fVtzeT4j622naM4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gbcnIjvxia8ocJymYL7XqvEwMNSG+Zi16hKuk1EsrTziTWePjVq+EszOO07z9p5Cj
	 VQCD9qpwN4kRoh3DQX87YyKSFvQuGCvlKYTQfKomcTZYGwdVtjZz+lyDR0inm6St6A
	 m4ilxpWOgxKplisbBgCs0xI4pL9Y+TfjWsnb7OaG4O58AzSJJKqHBUTAryx+j2UnXa
	 97XYm/QTf7ShXDyfAiiSD/Rk9VB2NnMRXvUqqZTVMAuysbJggnliNflc7ttiX7VeAn
	 G1ssBEq02JAJX0e4qamrdGNLUB7/5EtGTTkjQPAEsEWElx/Le8E3c85xPv31kiJdzp
	 QN28YfmIGHDVg==
Date: Thu, 03 Dec 2026 09:25:26 -1000
Message-ID: <b39b88c1e4d804faa2d5bf9ba9f6cb50@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Josef Bacik <josef@bacik.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] kernfs: fix two races in __kernfs_new_node()
In-Reply-To: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
References: <20261202-b4-kernfs-new-node-v1-0-25b4eb0468a2@bacik.io>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Wed, Dec 02, 2026 at 04:45:13PM +0000, Josef Bacik wrote:
> kernfs_find_and_get_node_by_id() can find a node in the idr while
> __kernfs_new_node() is still setting it up, and after its error path has
> freed it.  Patch 1 sets the deactivated bias before the node goes into
> the idr, and patch 2 frees the node with kernfs_free_rcu() on that error
> path.

For the series,

Acked-by: Tejun Heo <tj@kernel.org>

Thanks.

--
tejun
