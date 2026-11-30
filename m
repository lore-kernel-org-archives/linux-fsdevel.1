Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053693;
	b=gvl8EnUhfA5zkkknkyxFWZhSHoFiCxiW6cgm9K/AJk/z6TG8yLguYGc0jYjqQmZq2I42
	 k3TxNVobd1leBR0SejF2WKtlPMQKxIlg8l6OImjTW4hWe3cUvSDxSYkr1ciPiBhTs8/Ve
	 LopyZAgnr79/ufy0P2m5qez+w+EX6/OV1O7RZ4KDCrp0doIsVSSapJ68xNavcMcPO+l+p
	 K2KfCsLxOkgPmkVJnorEQwgcVyLPcfKPcfYI0CapUTxtB1vswH60+MccomuB/uqBqT6Ok
	 RiDwoVC380BdvjD50D5JhSspDa3gcwCDLQxXGxV7xJoQNh7z+knzNjOnbmqYdo62r1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H7lb2jdEGITsxBDY4c70WjeSgja6MdoM01ivDmC+Yb4=;
	b=ENMQFI9xAzROUV0Boz/5boYn9BboieO7Uatpu+vhp3pR6hrlWYSrXwsam178vugS2xq7
	 UcMQGswJJeYybmh+nD2THyC9kSSpSY+WsWWHXGhYLxp2ktCSBtKfHYeIvRYpKXR2L44TP
	 BJSQPGky7lnhvRJpOlaavthZlUw37WoZNeFPA+y4ktaeKksoQe4uDul0TqONuLA5DByXO
	 Wkb5MHM4Wkx9042hiTrAJmbOtNLPfa/AZii5kHWptKjKqDDPyFCKjO4x2IaPq35O5inxY
	 q9XWGuLr2Qm1BNrkurj0zoBKT3F3vrMPci8ORy4tfJo4PTFSnsz8Ah5uswbrDkTMq6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxa287Dl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910AE606A320;
	Mon, 30 Nov 2026 15:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxa287Dl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7691F000C1;
	Mon, 30 Nov 2026 15:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053693;
	bh=H7lb2jdEGITsxBDY4c70WjeSgja6MdoM01ivDmC+Yb4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bxa287DlwhUAXqpoIv/q0vaDdy8f51CsVI/Z3HPY1gsDNP9GqkkMYOmrL4zOMJJh6
	 uYmlNf9g8DiQzfbKTw0Pmp99jm6Nb9ZXQesJbgLVqGXj5S657fDevSC+cKeKEUNqm6
	 F48AIZwckL07KByPtwDchXL4N13aPikvR/lcXKLmxITZ/id4Q+fXRUHvES8EcqcvNi
	 H4d1E1vJDCUTrh8ZYIpb8TVvLXIiFhX5BJTBrxbq4R6zZJo9A2UDP4b6J+W6G9WxRO
	 LCUewVYR2mzS8i82LJmpXXGo9S2jheGudBoivFiqGQF2KdBOcbGzgrvMOYJa+XcncV
	 a2IZS2NFi9v5g==
Date: Mon, 30 Nov 2026 16:48:09 +0100
From: Christian Brauner <brauner@kernel.org>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xattrat: accept empty O_PATH file descriptors
Message-ID: <20261130-freimachen-viereck-belehren-7de30b4bc205@brauner>
References: <20260722151023.1308069-1-agruenba@redhat.com>
 <20261130-wehgetan-gebracht-glasbruch-8b0072439605@brauner>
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
In-Reply-To: <20261130-wehgetan-gebracht-glasbruch-8b0072439605@brauner>

On Mon, Nov 30, 2026 at 03:05:04PM +0100, Christian Brauner wrote:
> On Wed, 22 Jul 2026 17:10:22 +0200, Andreas Gruenbacher wrote:
> > Christian,
> > 
> > here's an updated patch for making the *xattrat() system calls accept
> > O_PATH file descriptors.
> > 
> > Compared to the previous version (see the discussion at [*]), this
> > version adds a fd_maybe_raw cleanup class that uses either fdget() or
> > fdget_raw() depending on which kinds of file descriptors are acceptable.
> > That's still a but ugly, but all the alternatives I could come up with
> > are much worse.
> > 
> > [...]
> 
> Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Actually I found a AT_FDCWD bug and to fix that we need to split some
stuff up so maybe we can even elide the new class.
