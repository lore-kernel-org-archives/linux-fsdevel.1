Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998032;
	b=oB+e0KVTYUFVH93QeyxkgGtzWCTmTcJr6B/ahihZ2fLUur/wkvLVWM7Y2sfK9cixJ1yf
	 +BvLbWHakdnzdBgmpNys3RS8Zef6kgygn0vKpG/TOWrorocWg0cpZqkQl8FBOa76VLPd+
	 WzVg3ZDX1QfhhcrBEMlA/Tpd2Nyk0djSaK4UIL6c8YiOBOVVvoHYa7COTweG7Ye/urNPW
	 r9CWN17mOkU2TfwziOibFO3jxv9jgMDMftnF+ZeDhLYAQTSZdIMsotC1+Y7RfLI2EAWI/
	 N+rz5gRS21qKKnEn5C9CSTEvWUC9/XPx1GdXL7RnFBK2djJgOWR9JBS4Bg8JfEIJ+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998032;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XiOwfUylEoUf8Joy74BvhP6fjZzE065g3s0qa7jJYjQ=;
	b=zgVcpMgSnMG/SmmKjcl4O/Og5fVeUxahFnztO+cJTJxG/gAG0W4uqf/atOlz9R1Joh4D
	 8P1OKW5B9pGLx07zZr9GxtG6ulBopnp7+nBt/KM/kwAiT5jO3jNpgiywuYDDTZstZZ0E9
	 hwBHXqCSrCLxOEfKLcYcyRB+zklw8n6FLOrtxUB13FRGKcaaitBB2i9i5gps8HKAC/PQA
	 yDcrWJORU7n4ZKeBLVZA9v85v3CmCFmC+mdDr5VH7dONnAAxjMgrCcgJ5U3BzWtz5f3ft
	 iKA8IEVnsCB51OV8AQICqDz/SYxNMXJrlBi+oc+yofPXZZNGKchep6mSIhfLjfiY/wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTdW3zcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3519606A329;
	Fri, 11 Dec 2026 14:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTdW3zcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B1D1F00A11;
	Fri, 11 Dec 2026 14:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998032;
	bh=XiOwfUylEoUf8Joy74BvhP6fjZzE065g3s0qa7jJYjQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NTdW3zcwlEj2GeBDc1v5j4hKVuGYLmYm49Ia8vEr90Vx0eNvz2t4ZPr8F3yzprOP/
	 LP4BBSFlm4vn4FKTToJ+PAu/+VkJ34z2kd1XYyLp3RWu/fJxatpQhxGKTuwnOO1gGE
	 F+dtIOWGH0wF1ohKEJtO25FqqwQPMEh/SFcEMJUFxMsIKXb6V3NtKDAxKo7GcOwmZL
	 cIVpoepIJIGjFfZggUXI/gNOUMGEpfh05x8iWGv+1LwNiJRXjn3wEtCGDTHsI6x5iC
	 HeN7bK6DEORsim13csOOQDJyqLP3kt0cMcA9uMhCSYQy2hYLK4SWTobt5KEa7A/JYc
	 F3CL726Oi4DDw==
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261120233037.124956-1-jiayuan.chen@linux.dev>
References: <20261120233037.124956-1-jiayuan.chen@linux.dev>
Subject: Re: [PATCH v2] eventpoll: check the event mask before taking
 ep->lock
Message-Id: <20261211-angehalten-bierkrug-bezwangen-42c6d3cd8128@brauner>
Date: Fri, 11 Dec 2026 15:07:09 +0100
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

On Sat, 21 Nov 2026 07:30:36 +0800, Jiayuan Chen wrote:
> ep_poll_callback() takes ep->lock and only then checks whether the
> event matches epi->event.events. But epi->event.events is not protected
> by ep->lock, ep_modify() and the EPOLLONESHOT disarm update it under
> ep->mtx.
> 
> So a wakeup for an event nobody asked for takes and releases ep->lock
> for nothing. E.g. a UDP socket registered with only EPOLLIN still gets
> EPOLLOUT wakeups when its tx skbs are freed.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] eventpoll: check the event mask before taking ep->lock
      (no commit info)

