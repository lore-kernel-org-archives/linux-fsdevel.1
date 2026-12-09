Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859164;
	b=b94XXIvt0QzlLEjC/6panIy+N1kOK32r56xDbNNWZY4Pys+AShEBnn5joCwtryGWbJrh
	 H+UBeRSZuPkr0vkrfMZvAvbipp0BM3QHC2yWR5Xnx5S06tYOkBXXY+EEVSmEkfErHBvrb
	 vEXX6JN3ePUaMCgGNst6BoP1eOrv0OeSXhs39dn8RkoqP6uYuVJti3f6F0oaamFFG8hX6
	 nJPjfzDf0qxbn//336fMUEAM0TTsp/XsgpgDZFSIx+boMEIHs0a9UojqReX7fgRLTE3Hw
	 3VYsnEsWgswSliill2htFGY9N8nHYK2CD9Dq62YiaBvfiYLgxtYcmo6nAM5whgtJ7tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859164;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NmywevxAPRSvcdTz/jE9sxP46yj6D4dgA426hdI7hYU=;
	b=J6LJwkYNCycvBTx97eC36ssfojnHieRyrO6HwbKeE954HC9mx2j4keeCMwSTyE4vSAYt
	 rQ2yEcnh7wTIRMHWcXJyJlfyHLV7lqbJSkeB8mnC5v6yBKSzf1/udT7TBwYlB31UUd8pl
	 T+G1svxh2lpvtrzP723hhDgwBbYGuXByA7ZxSH4eaudV7lEVItC6uAkPTjb916vMRIpAL
	 6ncQt9i1aJC4hqcXmSFapX0lxvIyvZ6qG3R5L7CprRG4W5ZBOTojBl/6smL+IdOMyL/aa
	 md1rZbIMlVm3E6kIqpFkCm97d+zh2MN1EShsjAerDFJy2nDPSA07cV9ZEeE+8UWkqiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1mFCXYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE75606A331
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 23:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1mFCXYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4BF1F00A04;
	Wed,  9 Dec 2026 23:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859164;
	bh=NmywevxAPRSvcdTz/jE9sxP46yj6D4dgA426hdI7hYU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J1mFCXYpMpveQL71qnzi7Ilis28zWK+eQZAfjIc8mPma5/ii/pqBnUuD//4CfMrht
	 /wS4yj7lvnm1zt2jsmCKfC0gg31tXLRcoeK2C8m4n3KAGpdR//YeDAHlyxi4QJySHV
	 zkisyX8J3CCLqmPTjdIzBXmTRhraYwlOw5EzKBIKrctQUp35lObjSPtfdPkAjXJvih
	 u71A+gvKZksNlE5vsxVtxlTH0sjIbubkg2pULF9Kup6MqjrlECpaam0FsStbCnlSSm
	 ncgF48Nv87XZy0VxwMhlpnMnYiHGtNgkrv66HT+DuBh2OiykGF30PO2XR1VCcF4yRM
	 1D8IHmvUVLo/g==
Date: Thu, 10 Dec 2026 00:32:41 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel <linux-fsdevel@vger.kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] readdir: use a kernel buffer for getdents64 callbacks
Message-ID: <20261210-fundort-erstmal-extrem-7f9cd166efdd@brauner>
References: <gmail-patch-mxfisp81.sq98fpoypdr7@linux-foundation.org>
 <20261209-verzogen-bewandern-umstand-ac0fb6dfe361@brauner>
 <CAHk-=why5u8jUX_wRKTu6hFsbScC=gBaM92ZeZOoQ_FNkmAo5w@mail.gmail.com>
 <20261209-haftbar-rezitieren-zeitdokument-a04be71f339e@brauner>
 <CAHk-=wgny=0YHw5=ptM1=9V3jVTG4Spm9bcpgUy-017jdwnx9g@mail.gmail.com>
 <20261209-vertragen-testphasen-morsen-2a898122c40c@brauner>
 <CAHk-=whsgmBJoAxvu2byAYL2s_HAQ2qU-GT8d55Sfac+4pjsrQ@mail.gmail.com>
 <gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org>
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
In-Reply-To: <gmail-patch-mxgoihdn.ilzwl7hr41q9@linux-foundation.org>

On Wed, Dec 09, 2026 at 02:07:39PM -0800, Linus Torvalds wrote:
> But here's a test patch in case anybody wants to try it (and find issues
> with it).

Crying a little for that fmode bit tbh.

So I've got what I think is a decent enough approach.
So it's your patches, my loop and then the EOF flag:

  https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.readdir.kbuf.eof

I moved the getdents64() bit into the shared getdents body so that
getdents() and the compat variant get it as well. The one thing I found
is that a directory that is removed after it was read to its end now
returns 0 where it used to return ENOENT. I kept the ENOENT. I also
added the generic procfs directories and overlayfs on top and a
selftest.

So the numbers are acceptable.
Note that my "readdir: look for '/' while copying the name" really makes
a huge difference. I put the numbers in the commit message. I tried to
clean it up a little but I'd leave it in. What I have there rn really
performs well when have normal-sized directories and scales really well
when they get larger.

I say we run with this and see how far we get and defer the more violent
hacks for later.
