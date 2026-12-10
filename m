Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919225;
	b=XZNAk/PLKm+2ewE2vUqkATQfXXpqrm+mZYXHHCRUE3WDnzwsqjezBJCdFBGmTe5/p6AY
	 CH8uODYzk2CH7TDJL3Y97DnQVNwKwuLIPezfeScWl9WsalGkuNAZHrsc9tGd2XfpE/vLo
	 /drQzw/Tpo2yo80hOoLe5OvJUzsYvUzgLHgu8YlqMClFOVUxhcx5rES2rhDITFJdhkXgU
	 pq4oejE8e2tAPcNqicPREfZkxLYqNjH8Y1YhXRvNjcPH8/4qyUDVjVIyGq+ULVuqvf27C
	 QwjK2z5kv07te4p1t+RJJ/0qEZLMFG3NNTLUSQscR+I6zQSrkdj9bxXaE27qRUYdFtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OjSKNDGvrufOjHcRVvaADxxjd+vwbn/zabvHjfAL7Hk=;
	b=NILpuQoyuxNDbqddfZegDpD1m3JecnbOcOra19OopRsC7QWKA5XidDe0aZncaA0eCulz
	 VmpGOSlWuDw3H/Tn0sbnwYEg51qvhvYlQOyaLXalMzjbVsxhz1lTM+9mhZLvZScpJiWFW
	 gU3V7DmOeclzgDFbUQgpwh63FluTwf7bQ9Lob2bg94+GzH+Dr9Pn4wgSZ7jrQ6e4fxlSN
	 XWN7lyzj9DQs1w2DCeTZH2YQmKYkLUFVFqKitibEu56KUYgfpSivDeuf7zIcFtJtpv5Oa
	 hhvrCpiQnozV/yOFEKwRDgkHcMgHcOtcQO9bBV8V6wGKT1jIl6N0YgT/kq7j2rxnpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrVDbACl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF3A606A338
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 16:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrVDbACl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3FD1F00936;
	Thu, 10 Dec 2026 16:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919225;
	bh=OjSKNDGvrufOjHcRVvaADxxjd+vwbn/zabvHjfAL7Hk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YrVDbAClpwCX7CNLzoVLJMOFDS97s8Eon/J8o3QEvhefy2wyWNnyOzVB1y8CJ/fae
	 rCCg0LyzLklYHC4svUszP47o9QZc4CgVE7NZBQq7L+jiO3Hg50B8ljtqL6/+cc+NzH
	 Ljuxv+XpgjhDpHbJNY6Gk6ICdF0zHmO2ogcBut8T7ukB/dMCALLBVEObMjytNvPLBv
	 B0mNU26quOjeyZUrmN837sn+utFFKHMK/qG22vQq7yaFCUxABNq1u5BI8a0o+Ipd8/
	 2+N9lE4JdUqQCHQUGXcNTGTI1ydNTgFou+80+gEjD7vjNE+dTlAp3cVPXAyvW/2VRg
	 FU3FEvzkJ4iFA==
Date: Thu, 10 Dec 2026 17:13:41 +0100
From: Christian Brauner <brauner@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org
Subject: Re: [RFC PATCH] xattr: account for existing values on replacement
Message-ID: <20261210-lustlos-moped-pochen-2ed772ab510e@brauner>
References: <20261204140104.834102-1-shawnq1@163.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204140104.834102-1-shawnq1@163.com>

On Fri, Dec 04, 2026 at 02:01:04PM +0000, Shawn Shao wrote:
>  fs/xattr.c                                    | 65 +++++++++++++++----
>  .../filesystems/xattr/xattr_sockfs_test.c     | 44 +++++++++++++
>  2 files changed, 96 insertions(+), 13 deletions(-)

Please don't lump selftests and semantic changes together into the same
patch. Send the change to simple_xattr_set_limited() and the selftest as
two separate patches.
