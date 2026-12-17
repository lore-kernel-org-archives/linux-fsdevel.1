Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527119;
	b=xvtlTPUDuICpP5vEIy/i7I4hca28TlSl1Wl2EdRrKD6IDaug9VFa8GCtjZKzjw9Mbnxc
	 2cnSCE6qI61IkiD03OK4A9qago5IzIvK2WIFHrSPLToxED6xab4jbf31bI/M+XX5Hhsaz
	 OOtiMSf8kMjDzWuHoAwUkzh4EgDQzs3Ptxy67Dhe6cTGutW/ty6LzLHS1mhPBngLlm8Ru
	 FFup9ECCYWfnKUJUJTJA/Ip/htzHe6FX+C4Gyym2wDLci8A6lnzfte470lW7n6n6UPl0Z
	 Qwh1061ag3OgGcvHH5+Eu+46ucjBfZJmizkUMkqu2qaRX4OKRc5+Vs/Np3a0NeBb7ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
	b=U7L63XYujOx5GBkZSwX3gmyZYXkexRNgm9d+KZhlHmozsv75hluu4l6QzC5oDuNCuGvt
	 CAXDdFVNuBmakAasBfShhOhPycnpGyzYgr3cmvpiU5MoKfNX38GMZkcW0fpQYwelj8br8
	 cTA9f/XLaEgnhwGS3rm9Wi/YR9ifbaFeKekcQx6oQXhWGSk9pqg5twJQBNW80dyNSMgOV
	 j7PFVlNhiRNvX2GSBL9Rvyzd0uysvFQZz6VBvX7bzN5SnH90MsthljNiUr0cR916nZ04E
	 5WiLrRHXAibcLMCx5S6W0T35KEmmCRUcDWp4ZqAnib1GQP7Wev6EVIXywhQ04UjBTIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC69606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC69606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56ac34384bso111737766b.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:05:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527118; cv=none;
        d=google.com; s=arc-20260327;
        b=DWEvmsn1ieCE+KQLTJ7+9lta77ek/05TWgwffVXHMdoq16ooVghaDZavkRxKeANkty
         +61fBr8lBQx9rxWV651xq/nM4ysKcBzK2t2ErgzDgumVVujilwbh6SiPaPpkURuS5c5c
         Th/xrr86XzJ9Ab0DoVcUgIGOyE+uKkBhiiPYF7wRVVUiuHwBu3g7z0FXQccAIUYNhPTe
         tVFU0/PopeRA8wwSzIKXgSAnuE3Zga5eXimJGtUjklkMRyGnHfKqeERNXx0zEYniRK8n
         BJI6LcX9fUsx73ymm7pXgxqci8aYz/zhBWhWNxFGDc6DvkiGbdP402q4XgLk6lR19+ZM
         IePw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        fh=8QUx87t9E3BIalKxKJPuTIohWQFEmFCk5VBRpvFH1mA=;
        b=pnkd7MC6JVv0G/kc6e3rO/GbxF8FGdwLoBV774FW9bxL+OznG14I8Ke4TLfcxk+58B
         oeSdIcHagJXa3pSDWs+oyjVOVaJQucX/4mVmFvKkEaaeew4DFP/hMFD954Ogvx3VZkgR
         NxoQvaNS/8kYFLjoEhVPKbbzx54bSRQZKqEwVPGhRC+XOxtyNahIS28cZEFfW8DYhUzd
         094eVlaeIHlkJWZ22KaZykcoVstJqtoMj2mO9n1GxWUZDiFoOdvA9IsjcNmrFiskCWOG
         onsL6b5Tx4rpiFxtl4UpMfu4JR81waC3pD0VWiGTd9bZ9lyPkwbkeAq4xd/j/s+uuwm0
         PWqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527118; x=1798131918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=Gh5iyWMmkINvi/fWs2dGH9z2UOryfYopDsIPBNgtJQ72KrQ8CB6yUDVvSBJBtanBga
         lzNgpQ4ugotr6p4bBtyBSlRsBPGp89wXjV3QqKMHhJok+jsnRDJvw5aWZsjUvxGVR3p3
         VsFGbGj+MXCUYLvbVQiCFTx4Jor9WFOUXNRlnd36dgbSlIPfncOCoXE6N9QeG9MUMcek
         ucZmhA23HfP2ZZm6QFiYlXoSj1wf2MlDBGPdDXCFVDF3D6Kb4so03tK78TUXPQrxO369
         HQqzoCB1HnPf3rHp+TTL4yJx9hlylcVYuBEnau26r7hAEv5GegMPZzg/bGhm+nXthIWm
         LX3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527118; x=1798131918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=EID/oPM0w+olwl9A5PxguG2fP92I4Li1VfiP+muhkXVZ4QrvdmPRUZSJVX7VUMMcW3
         kV1tbUP9L3jbPSsrP8iX2WxFZVYaniq9Q2sQ772JzeCC1A5iC+TxNMPg5rFfZt5TY116
         QCdp+emDLxM7+qd8p5wcr6Df1VRVyoKDWyzE7ztKZARBPCRS4dv1EIxALMs2Vz8jEdUp
         i/FseJYI5oHTgDSBAKVGDWSlZJshcggoxPuWfywohSfqcNuWe3HWbJ3V0CrMuB7ovU/T
         6/HToowyWOomkXjw0oCaQLEgxVV/JdD+2Iipd3PFAQWEUTD1Da6SRwlxtYpUIOO7coAI
         oB0g==
X-Forwarded-Encrypted: i=1; AL+hErFZGVReuMpbtKobD+Ics0BU6iF8gGPzOsoYZN2k789749ll1DYMPpktExH4lC5iyi4cadUV91yMllOhgZiU@vger.kernel.org
X-Gm-Message-State: AB4q+uH5rE3yk6By5vom7HJdChdObj8IAVf0pZKOQHZWSK/ckaL6OXqE
	qFJ55COpJ782Fl7DLib64q62iOk3jL0IwTZGQwUOX8/8WRFkR9ZJeUj5bSU0NJGClw4Y8Apu4Jr
	j2bwZEHUsE1k7wDnL1wzPtFX5gckS8po=
X-Gm-Gg: AZFdTZfbO7ZfjKkZH1TV2Vywpr9AROsXeEqJnUC2BCeAiswoSwPargLEIR67qMds4ax
	OVT98biZ3U4qBtSV15ZOngv69gytXiSWITh6EhMPR+FRAekx006/WjbC8hUfktxLH6nAO3uUrpO
	vuwWfyk498tOkhcjsr4doFxQbiXla3h/qdhmYht6ln0ern+uwAbB5NdCWodlhYUlT89JTcWkSJ0
	3j0ackU/JziL7EPcotH9s/YAW1uAFv+SE77vjCgAQnbzVtk11LhrL/jR3Rqeho9AcYrpc2hME7N
	xwPrfAH1VjVZNya+ZAit+iCc0JJIBKrHM5D8OkwCajBQn7athMnpyfr9eRiH3xiJDdx58O2R1yO
	crqO6l9/eLErIegfAZ5BDt6h7Jbbl8pDXrAipsUnUdDLYxBYoQoVD7FDpYA==
X-Received: by 2002:a17:907:3f9a:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c56a35bce43mr190464966b.19.1797527117491; Thu, 17 Dec 2026
 09:05:17 -0800 (PST)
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
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org>
In-Reply-To: <20261218-acl-reply-jlayton-1@snowrabbit.org>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:04:40 +0100
X-Gm-Features: Aa3M54qUYnHsKp5urXVEdPojQVWoGB_2COVfylXCBZ6r6OcnxbkrxTixb-DNU-Q
Message-ID: <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, cel@kernel.org, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, trondmy@kernel.org, 
	anna@kernel.org, agruenba@redhat.com, bfields@fieldses.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowrabbit=
.org> wrote:
>
> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > It might be more palatable to do this with export_operations instead of
> > inode_operations. This mainly be of interest to nfsd anyway.
>
> Thank you for reading it. For these three patches on their own, I think
> you are right: nfsd is the only caller, and an export operation would do.
>
> I went with inode operations because of what I would like to send after
> this. One part has the VFS present system.nfs4_acl and its dacl and sacl
> siblings from the same operations, so a local nfs4_getfacl sees what a
> client sees. The other has setattr_prepare() ask the filesystem, rather
> than the owner check, whether a chmod or chown is allowed when its ACL
> says so. AFS-style directory ACLs are the case I have in front of me:
> there a writer of the directory may chmod a file it does not own. Both
> need the inode, not the export.
>
> If you would rather keep it to nfsd until those are worth discussing, I
> can rework this round around export_operations.
>
> > Quite a few sashiko comments on this, fwiw. You should probably have a
> > look.
>
> Thanks, I am going through them. Some are real, the ACL cache on the
> client in particular, and I will fix those before the next posting.
>
> > The main question I have is what your use case is. What are you
> > planning to do with this?
> >
> > Are you reexporting NFS from a 3rd party server with nfsd and want to
> > pass through native v4 ACLs? Or are you doing this to get access to
> > native v4 acls with an out-of-tree filesystem like ZFS?
>
> The second. What I want is ZFS with its native ACLs exported by nfsd,

Please add Linux NTFS here too. NTFS has WinNT ACLs, which are like
NFSv4/ZFS ACLs, and direct 1:1 ACL access would be preferable. The
POSIX-draft ACLs to WinNT ACLs API always ruin them.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
