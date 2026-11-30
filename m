Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050409;
	b=OHdR3tFfRQAKeqEBDeCeC1JzEUWJINlSfGNEdTYv8/M5CeUI4uGgqMFEubE+ZbjLBD4h
	 m/2cE7wOGcVQ1XYPSZmHTfOYxT44v0mfmFmmScxe6AHXV1VevAD+jG+IXKqHyp5IQ5W1w
	 7O9jcXCVMRzqejiVqMSioTXXx0tpJ0XhfcRe8BzrI3/KKaSJTIBCT7AaZntIKxSAJaJcQ
	 78VGRBEwWB3z9iq7E5gJ9HU5dm/M/2P4yyI7ln5Bo0LnMYI/X81ZJRK22iXX6ap/WX0Lv
	 VdSrohDZ7U6BYcgaw7vOQ03oLhqzwF9AMcHScy0auzvSZUBmV/W4Mb2D3xDLLWivFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050409;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x/WZbQGp435hu/ePRRhMUCFQr9O0ISOEM3IbR+FLHN8=;
	b=zhwPiaZ2ZmPNRNtrS14QP3RiDjyaOsTiv2N+qH45yYGSskNNRI2PO7zt51fU0YycWswu
	 381zBtQJ/qPwaFoFM3TD8VOzH12wToMI2gNWEpKqZ+AoKvPzWXbTTZumaXS5wNq6anq3Y
	 8n36GX+ymjPADpiTTwcJFEel23LGLh9+p60Ce9OSmdGET9sYSNu1p+9bu4kVmdrT8yHOS
	 jqzzTOdrnEWkzF+DRMT/WwYVaIZ6cIAenAP/W3chGm6r8xuHQkCnTpPXRNkhS3nI1yGO9
	 5P7AMb9PDtqQOyZRGD2LtlLDwF2wFRpDKsmiZ+Oj9XcDQHQBRKBPqvx9Pi67LYxsYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRO+2u1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35568606A32C;
	Mon, 30 Nov 2026 14:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRO+2u1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07381F00897;
	Mon, 30 Nov 2026 14:53:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050408;
	bh=x/WZbQGp435hu/ePRRhMUCFQr9O0ISOEM3IbR+FLHN8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VRO+2u1lbxMObtGO8bnRZduC5TSOfJ9h54LmU4HXiwMGrTv5oALJ9lfelSOMTRfPE
	 k4Scofaluy7dtT5OcyHIXVEvvFhN/YOuwVyRXSTpMUpNgG++weNpGLicyjCql4UR1o
	 2D0V6tfhhRk6wkxMmhdhc5Q2XdRhYEzZbW7Yr1qJIW7sEDQsFEJLm1QFDyruslPaUM
	 wLttfIJ84nG92Ep3K8mOAJ42UXp7qHk9zcYUO6+IzgyQ7UXADrreg80/SzKWqmLe7n
	 J9glQ1ogPBxC6zBaQbHZoiFm4GL8UhQwDfnkylhsiQahgfisj3DxXq+cHJJB7SyzVf
	 mc0inE1KmL2iQ==
Date: Mon, 30 Nov 2026 15:53:22 +0100
From: Christian Brauner <brauner@kernel.org>
To: Jori Koolstra <jkoolstra@xs4all.nl>
Cc: viro@zeniv.linux.org.uk, jack@suse.cz, neil@brown.name, 
	cyphar@cyphar.com, jlayton@kernel.org, amir73il@gmail.com, shakeel.butt@linux.dev, 
	gregkh@linuxfoundation.org, tj@kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 00/12] vfs: add O_CREAT|O_DIRECTORY to open*(2)
Message-ID: <20261130-zugzwang-felsen-nimmst-4185af5f7317@brauner>
References: <20261024213539.1307600-1-jkoolstra@xs4all.nl>
 <20261118-moment-gehhilfe-gefangen-ce4618af6b54@brauner>
 <637456056.2253868.1795382423235@kpc.webmail.kpnmail.nl>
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
In-Reply-To: <637456056.2253868.1795382423235@kpc.webmail.kpnmail.nl>

On Sun, Nov 22, 2026 at 10:20:23PM +0100, Jori Koolstra wrote:
> However, I am not sure that relying on holding the parent's i_rwsem is
> sufficient for the atomicity that we are trying to provide. Afaict nothing
> in the kernfs layer prevents you from removing a grandparent and a recursive
> kernfs_remove() of an ancestor never touches the immediate parent's i_rwsem.

cgroup cannot hit it because cgroup_destroy_locked() refuses to remove a
group with online children. The only other case is resctrl.

While an rmdir() of a control group removes mon_groups/<new> without
ever taking the i_rwsem of mon_groups it still can't hand out the wrong
directory.

The lookup in kernfs_iop_mkdir() runs under kernfs_rwsem and either
finds nothing or finds an inactive node that kernfs_get_inode_locked()
refuses. And both end in -ESTALE.

Afaict, nothign in between can grab that name:

* kernfs_add_one() refuses a parent that is being removed
* a new node of that name under a live parent needs the i_rwsem we're holding

So either you get the directory you created or the open fails.

> Also, returning -ESTALE, if you set LOOKUP_REVAL, can make open(O_CREAT|O_DIRECTORY)
> return -ENOENT. Not sure if that is what you want.

I think that's what we want. The retry runs after the removal so it
returns what you'd get if the rmdir() had won outright.
