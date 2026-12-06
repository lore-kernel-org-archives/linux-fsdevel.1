Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=oBxov+zgez6JPJ6eL0gI0id3KA9nSJ00k1v0RjR9YIWQHsEYWTtbni9nsapPYZagAbCV
	 s6Ax5HaioVcF5B5D2RT4hIG+7zSGvlWmNrS069Er0rWfOaWLfpWxhx45VvjFkoOLL5erC
	 EwMee83n5ADSkdO5hJtB8ENqRdZKUcqXIwnOK7jnOTEXS4BPC+E87qDp1Xa/uX3EJaBs1
	 KOQ18N5KUxRpLa5OVDALhxFTAjDOCYWMMwvu5i80LslqGkH6EHNXvJxm1Q5WXbt7SNt7z
	 pA7bIQNp4yJAvJZ/r+PBlXdXu66CFqRErV4/wqmfvD1tbAdO43sqySyOtuPhQZ24D+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=SwUL4su3DFY6AXbqNhBipsnf1HCZ2cAwLo2I6PCOJKSzAW26uANQt8DYNfeLDW1vumtp
	 ECfptKdyU7x9Q0mFAtjbyoRDCS7R7vDlgV/+4HwrK8n9VbUu2CDMV5E68EBaK/JllFCIm
	 q39CutQ7sOBeNzUaqcY55I8/BBIZ3CoE3aR9gG/Luqp+j35V/MFZx+sb/73P00FGJ1/VH
	 yQ3l/Lo0YZW8F0NI64EI4TbdplDI6Fu7itDytxygBGHwh2IGsxlsIgarNrW7FHM1B+EVd
	 sbwTI3w+Uf0f1bQXkfmEqxMY73GWKyeH3eqh11NaQ0oB/Ysch39eQHwtVZiriZM2Cpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925CA606A332
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3507201a12.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=dHHxlmfeZNq3sfp5sLHyGTk+/YDzu1FA5bLTZzPuf+bWWtN56Mbs0OSKDx62hbx6od
         RJQDqzbNrlDjWj7eaCY0WYf4SogX+5Jos+8TycuJiXphKqH8qmPv0zM4NSiBzJgf0W7S
         HnmiPqc6NAMy3FzJ8Tv9hXXbsC5N5Kf0sZtj+1yPaE4SUvuk0IIsG3GcZEWgedyw2nlV
         9YgvLYPXVlZyTy2XgqfkeDCM3auuIHAp7F9zonvFfZ4abYzxe9YlocyKb65RqJuvV0cX
         fX3rHsFVoRzuMTE9aJivUQpTQa2bIufi4BEoAosyT3FmhdWymXTFCX3mLPSoyMfGobYT
         a9DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=cvs7wVkZbXbQVVYaLNFO4tpYcKRbXgPoGsGUZ0fHEXE=;
        b=NDDMYlppjfeiYFkqOKcFSxV4XTocP5sv6LLUo8hX4jbU7ta7cA8e/bxebBcGX+4pBd
         XJPsrxvdISrXTREEhKiegwM+zijhS/pn3hdLEn2JaCjJFhGKOIdtg5wYd8gHmygneVYy
         auSBrwzT59pMcZBpRgnCosZvIq1KhDkO0F3t+cEavrFXCedOWnsDpzMDtMn0WXJ1Rl39
         SmQBALMHUeTpNs2CtccVZDsPI2PlTyXglSLaHNBFt9nuM0Yh0YJZY5IYtsrqb/3sHq1d
         aEj11EikNA/S59ZZyo9MRiRJAETuJTN0F/CfxqLJx2h57axmBnJ5HaJgr+E5covE9m0Z
         1iFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=jyottJxKJpoXXgZ4x055F6Wu7cJgwoBQpGWCwTFVx6Yl/EtDk153enxTN5l9Oj5knW
         I9M11HBDu9lROhQEUQBZKXBiqvfwbaRGMhejrr2m077i+6czC8c7WCNaV4sbcB38OqO8
         ZvZ4i7gMucLNPfLOHixbzC46f8nRW6EHXX5QTV5Kb8JxhLnppqeQsvqUuVyL3LjRrWEq
         +88QOXJJ4nyCWMcGEBBj941jivxh4Eq51zd28ZyeUHh91hcRHgz8b4Vd4Fdc7xRgY2lt
         KDbuuIu7f6vg9urH860c0W9Pz+p1eCPBiYTVH2siWb+mwOT8JiZwmHD3omnW5iQnMeon
         M/8w==
X-Forwarded-Encrypted: i=1; AL+hErFWRiAbK7HfuTaMVDQVS11EaJCJmLCPn3WecWaEpvSlBimVCmy0L4vO+ZFHBEtkpLt+c+FToUkYiKzysPg6@vger.kernel.org
X-Gm-Message-State: AB4q+uGgECGERZXw0RHJd95jK1Ioe8VreGzO9w35stcwN9cSx8Z7L8wC
	rKLy6M4NpoZDQtQjmvaxT8UeikjH18OH7U6x5TeMYCq+U5BC5/B+RkMX3sSxcPMJI+dJSBmKMLd
	V6pY+dYUKYOjTou64VJXwiSX8hO3lYRU=
X-Gm-Gg: AZFdTZf9bylhSW5yfQVLEdUte+s9VMw0KAlcjdpIymgmkNl2thO58UMckEgHZNJOMaN
	lpG2V/qx8TRU/JJWV80gcbVeG7Dla0URPVcMzbslAoWLr4TKncPOwmpRgDz/++ieWWLC7K56u6G
	fFnPeT8T06OgTfmIxtOv6A6owF+Jz/C663AK6CT9wMtICs60E4NqEFDXxnITZHvQTf9eFVASe87
	L2yDnayx+uOVG8Ma7KVFJtWz13FIspwQu/ppWthfxDegzBLTRiveMvDVNohR65c74NgsjlUA5C3
	8/qJDhAtUSYKhwmFLRaATG3lZpEyaJHDsB5KTUH9MdbgrUeHEPL0RimsRaR+iVhq19qyBTmPqoS
	Zw4JaPRfH2vlDeqFDAPvwcp+wz4tLrOJHH6JZipb3iA3c9fm5s4F2PhmagFwznKzsVJQgFA==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
