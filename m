Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531344;
	b=OwHoPBq1LRi7bvBnzQS3ZuzR0LI7oe1+Yu8QY12VDyfEZwtmOYsWu4fyHQWGlK+7qWJk
	 cAOkYPMCAIPx0JPoV+V3IL3PVtPrNpJEpWaw18ybTcJkgvXhepg4pgkYHRTAb/Bv1pNdg
	 LCsp18ywHLQy8+Ot1yM+zxmxHyQvRIoM05nCovWeJzxOzxAKSPowGHYwlh2Alv3BjPGJP
	 1EzuK9pUcNvoh6Cn3UBbUjepoOLCGOn+AOJeybHooZGzgq/OquNX5hSy9sjaEPQeHxDKw
	 eT2E+jkrqBRZVdFPMK0GmL03L4MHHWbbGlErZ2V97HnZl2OQqOeU7tBgWsEMaJkezWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
	b=nRqwlCGYgY8X/anx0M7YRtD3Dmc7Tu1hteUjjSQGAvFdgLQNqtTQxnD/NcQPj6gA1bEt
	 +8+aAcCyUbqsw+qi3gnBaCymJhkeUO0HKugRRoQtwJ7zE4HvJNfkVNe+yXTwfqIov/84b
	 kZmiJaAB5QEJvTxxOH21GBcQ7+Fdgdnt9LkRRinJ+rVmHhm4oHuGUXMlM9PZwp+Yun8JV
	 Qv7FA7zQV0G8hRTjtv8FfBFWWUpu7vjWqrB4pdDrKV72SC+bSz5WaiZ83neR7gXN0LmF/
	 nNUDz8kP+I9+mfNNPnb+0d94fXpF/jm/UmAvYuSC0oKVFnXC7VkdTJTKkkrNocrrN6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/KJKbpg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014ED606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 18:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/KJKbpg
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b0803169eso121029985a.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 10:15:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531343; cv=none;
        d=google.com; s=arc-20260327;
        b=JXQNByinn57A1BN1IqDwcl+PvOlP04Fpw2xVSrbIIKvsGYnkgf0NVDOtmB/CLCk22X
         uHdxkI7ciTFlSjUNoxGVSrfhq6hUWpxUDf4XDwmfg55m89JwMx9HVgSJe8GYLFW5uIhw
         nX5m4GCl59t1ZdQVX85Cjkaw840819nJrjx7IY5LZRWtDZCm6jha0CT+9pdNWmg2Kr+M
         ANaVK+H22LrezdnZOYpNwdiGLtHUMpdqkZpYUpKubLsGqUJrqw4+lfDMDiBapWYB7l3c
         onw2TxUzeE2HJjWcSYIjo9leu3GKpvM3Tu2oB89ExqNooxzWfbK0l9cCdNcB2CiYCBGI
         1W2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        fh=1R1QZd75Qx24Tvt8FTH3uFNi6h56Qa3/xF8pjAA1awM=;
        b=W5+awUHqyXe+cKY/LOaWakQkfsUySg6LJeWt88Oqpv3bklbp6RtNHi5ZTV8cruEfJt
         u51wa0N3qSKt2m7xKzkraSDAXd/uaCA+u/SdPtHmyH1tHKweOBAKPQrbP2wc4X2l/tPv
         PiHLlxHs1DN4HVzZa9jy/PC0HzEVj1srb+hXpYr2pHYtI+Q+XBv9P0qi6lok5F14X760
         98h6Ae6kafiivs+aYSYOE4WKjBLGWOUJKmiMycXI0oixEm6w6tQOrAYzknn1S7zM4sxt
         +bdzgvCDp4zVXq1UNWL5tWk7eP565QQuZ/ghJ9X0NScXieXgRBnBxWBrIqAmDkcOvVz+
         2YdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531343; x=1798136143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=f/KJKbpgTRXgzKOlmSJuy6zqnlvqbddOg/+Wb5ufgS+fSGhUH3cSWDUJ5AYszVYhh1
         UhpBPTVoSBVlGVYzSB/mw5bxqiewL7abTpvtndWVaQbaASNRyhwYcVWazkJMdyYrTQdf
         dk9qyT2XFOoM+b/gH+4hn/+alwC8jXPnyUyEnUNA6DJ+zwJsDDdWRHCLdvG0U6CZrs7g
         WmfHftKx+4QOm82ETKN99cVH+qUVsX7aZkWnguC6maEEUDpwOnz1eTtxYr6MBSD+YCDm
         lTHF232EV1HC50YApYq9V9ObyyEGA9p3a5oZjJ4boHzCwbx9qryqogGiCWJ/IhmSFgS+
         EmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531343; x=1798136143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=CiG69fx0kTVfiUGyAHl7mQMAJDpMIMeM6wi6tygq2wNNhAOBdGrm1y6WNRLupLbktt
         pCStJKMx1bkzpnpEMy1PUc7d3fZQ57eim1pITrylOj0sw9Mjk79zbSN9l8H7dl3wUFBG
         L1yfRKWb2YDWF7hCQt07mI2GR2YAkemyZPEelNJYdqY191k5RyYlfxW+8VD7zosgGbyl
         PORBKSEC4HQx6ee28Y1878q6Gb0ScYmJ7KzQK6r7hhRa+nj2EnhmAQyE9w69k/rSQBZE
         qV+TgXFOT1ZCny2RJ0O2NCbfDXV5QnN97spHBzBtG5ommBvl9ci9lx6zi+Pe2amC+vQn
         Kk7Q==
X-Forwarded-Encrypted: i=1; AL+hErGcm4RF2bL/bREva6yKdQhZUkVgHGT4GRt5XyyuLynHJbW9sacxrTQzWinVQzjM5hXRDdB4C3NFyzqG7SjU@vger.kernel.org
X-Gm-Message-State: AB4q+uExg9QS3AmQgJ2jC0SXn1f5SnUKG/QCJt1IhXmNsM2R+Ja57Bol
	NFjTe8NvGKbLBziF9poZxNJnizfo5i7VDW3gu+Qt3MTrwA4JgC3WPRScrjsobCzKyltnuLCoZUG
	l7euDdmvwr8iM+Nb9Uu0/jpMUzrlm7/Y=
X-Gm-Gg: AZFdTZcitdoY24sD+H/FKYjn2Nlxcv4oP2TxqVx/j+ffk7XeOWy0f3W0Usw7JU6XFts
	f97D1JadWxa1TfAaO7mnzpWuHDc/UUnOpXp8qyoiYtQZPgDABhbhahqXpUNflzLfqyUWWTwly5A
	hg4ZYgLTqeC6+ATxTtMo/sTuJgxA2taobC9uDgKxBbT4WSBA2uIlPtXs0sTqRgMJS5TmEXV1c55
	E3Vr04jpQtmS8CA7sWRnXT9VjLygHoFrI7M5RF6IbASOjyvs6tSIUusKKITKwBqkeIJ6BN6WEwP
	KN4ekXJBs+/H+eGSBQwTGdSUTgnXcDnKe/Fwy6HuSlpRSJTPI11vero1lsVibFoOQwMgv3zBrv4
	F/mYJqhdHZr2l8PCcagxtawiSB0/UnknIo9lwfFv+32AZjwzYB28vbNAHcb7XyjaKCsAtw177fp
	uXAM4qoY6yKmGU
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id
 af79cd13be357-94f126c86a9mr371193985a.65.1797531342726; Thu, 17 Dec 2026
 10:15:42 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com> <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
In-Reply-To: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
Reply-To: mjnowen@gmail.com
From: Mike Owen <mjnowen@gmail.com>
Date: Thu, 17 Dec 2026 18:15:31 +0000
X-Gm-Features: Aa3M54r7Z47bRLexUhtxAYRf7JxmvOIHO3K_8LOWDLbuRiGYrN-r3Co5NjM9NS8
Message-ID: <CADFF-zc6WX=xjb1QkzNsJ8UvjmZE+M0zVpH-Ex0KE7sB9hpdRQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Showta Ishizaki <zakinko@snowrabbit.org>, 
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>Are you reexporting NFS from a 3rd party server with nfsd and want to
pass through native v4 ACLs? Or are you doing this to get access to
native v4 acls with an out-of-tree filesystem like ZFS?

FWIW, pass-through native v4 ACLs working in the re-export use-case
would be awesome to see!

On Thu, 17 Dec 2026 at 17:48, Takeshi Nishimura
<takeshi.nishimura.linux@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrot=
e:
> >
> >
> >
> > On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snow=
rabbit.org> wrote:
> > >>
> > >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > >> > It might be more palatable to do this with export_operations inste=
ad of
> > >> > inode_operations. This mainly be of interest to nfsd anyway.
> > >>
> > >> Thank you for reading it. For these three patches on their own, I th=
ink
> > >> you are right: nfsd is the only caller, and an export operation woul=
d do.
> > >>
> > >> I went with inode operations because of what I would like to send af=
ter
> > >> this. One part has the VFS present system.nfs4_acl and its dacl and =
sacl
> > >> siblings from the same operations, so a local nfs4_getfacl sees what=
 a
> > >> client sees. The other has setattr_prepare() ask the filesystem, rat=
her
> > >> than the owner check, whether a chmod or chown is allowed when its A=
CL
> > >> says so. AFS-style directory ACLs are the case I have in front of me=
:
> > >> there a writer of the directory may chmod a file it does not own. Bo=
th
> > >> need the inode, not the export.
> > >>
> > >> If you would rather keep it to nfsd until those are worth discussing=
, I
> > >> can rework this round around export_operations.
> > >>
> > >> > Quite a few sashiko comments on this, fwiw. You should probably ha=
ve a
> > >> > look.
> > >>
> > >> Thanks, I am going through them. Some are real, the ACL cache on the
> > >> client in particular, and I will fix those before the next posting.
> > >>
> > >> > The main question I have is what your use case is. What are you
> > >> > planning to do with this?
> > >> >
> > >> > Are you reexporting NFS from a 3rd party server with nfsd and want=
 to
> > >> > pass through native v4 ACLs? Or are you doing this to get access t=
o
> > >> > native v4 acls with an out-of-tree filesystem like ZFS?
> > >>
> > >> The second. What I want is ZFS with its native ACLs exported by nfsd=
,
> >
> > A similar mechanism has already been proposed:
> >
> > https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel=
.org/
> >
> > And NAK'd:
>
> Which mechanism, or API, would you recommend to implement NFSv4 ACL
> access from nfsd to a Linux filesystem then?
> --
> Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
> Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
>
