Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845281;
	b=nN9GqfBS5riBGSfjhvmNEui29Nb36IkQBuXnZGTlo+scR02e4DiZHuwl8wYmMM0B4M8Y
	 Uve9vgg3if7o4hqk+1Kus/1Dc3rMsAmLQro9ZJo5wzLt9mYCRKNj9fBeDx3WunwLep1ua
	 2KtMkaZygC3gfMXdGovVNSIPFfz+gbez88W+JFq7vJ6BZ0AZjyOsro0fikED89Zn3J6iT
	 NAD6sykXw+/wHuEOrIsOyg+CfJKdNW7FtooGvXt/g6Sa6rsx7B846BdGt9QKi+HMAfF5G
	 yi80IJnyZKkihdEPYjgpsIeLAfGerD4tEzy+d7PQ4ehogXC2R3bgMbHGuCb5gqllqBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
	b=Kr7Y0jkuKqAKxxHxpomY5swNpSyriq01S1FedYHq2y+SK16e2wuddEjW0P6SyZFyVZDT
	 H3oz89gr9yfSRXo0iNI0t+hCvJr9CcdodAhkLJgDV8Z5sU5I7V33wHJfDJ2Z4V1h4Ml1c
	 xlbAO71h43vX+ZCgLaBCmFfj1XVGkB6+KGCoeiQ8xC/bIlBE00dRQovpqWgPfAFPx3EZ7
	 91bpznd/11gMd9jTKUEUf4zrsKc7QV5zMDygckuvwWcWQX5J1zc6r5eFsRDQw/Almn7lx
	 PFgV59hTXnB1jFijH1O41AlSAfGU1NbO5du5Ywkzrriy6L9NOH0EzU17oy+sDVfovOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ADB606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ADB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so290316a12.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 01:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845280; cv=none;
        d=google.com; s=arc-20260327;
        b=YgG7wu7iqNu0W4kNB/VgP6MmCb7KzbZdw79IQBHXtpgU2wjooNhNOqm2gYGd+gT53F
         6ynUAIl6ns0GEMrkpfZfWVXQNM5WAPsVk/Qz58AOD6NrvK48rhDHgpew5utETUDYpSq2
         yMYSZi6HqAEvLTa6IH7s+z9qweWGWZDOquDLbIs53MeqXLETGo3olRniN1y+RkxQRCr0
         PhnewAqtllwM0sWlij4xjm65HiPs/siw+aJ6rFE5Hh0Ui2jqXehPCZM0VeMQlf51oBxQ
         KmMvKxVoGbOdIwwBoA9pjNvfdqaKF8HRs7othlRUQ4u89Db22+B8LxdNJ1X09e6jxVQi
         rx1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        fh=VR/BNXXd6KxAFUoET7GDWhXFPYon3XA1+ED5icXM4J4=;
        b=HfIYt9+5a800X5pTawcuLz/ag/qC0uf7J2Cx4Daj6LMKVZifpBQJyNUwE58v8W37NU
         X6wcYh2/J8QdS0AxO14MTaFuTK0UadSsHRM0ddIyrRsQmSq6GJCyKMPaOJabGfbbmM2e
         kiRyzzuiSW4xFkhHZWtngc/kPhc/cVpuZ1UvxmhyDgHyU0MsSfxwdhEwj3cqnBVFvUJs
         J7uqll2088s6PwbawxS4BD3mcfny56mfu/hjz/RtiDU8gqa1qwqvhefmMsJZ042O1CQV
         cx5ynhlmn0zrw960QCQmrsKwPC8DAshKaM+WgH8anuJsENe+mKTdqIKheWbfNCIKfCTp
         mBDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845280; x=1798450080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=hxheChDNdzZsu9m1DiCRZCXnjrhQVg8vgKq5f5HBvX8Rdy3luA7ehDROs6z5zkDrz9
         BXVjJWUebw0epkeRHSP3a48HtxZb10pMLxArD7zkpk9BnYZ/G2msWVW8VtI09Hh7jocv
         TOoAI0mJdCZpLCisYu72t7g45wZs1Q3eCTCZw6q4Z66CLIvOnv81HixkHR12KNz8PTFH
         VC4kfMRbP8Q4BdOmfZ64QYwkTGf+PnuPuOeheJoXmcPBh/TsqPLEbQAxWQ8+OQNqkHHc
         g3k5hY/n9KTPtkKPsZXC6d7qsEGJHWoAovl2kD7Vb7NMKIznTaPmTAU3WVbqy+bfr/Cp
         zknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845280; x=1798450080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=ZBll3Fcj3GCxuf6Bi/0uEourvT6TOg97BxfFj8t57P0Ba6s7Nnbu62VM4XflZg0BhE
         OYumgC51K+qzORVNFJGox7cCSD/z9I2AIFFGKHwNo+WyAgqoAOQeM5z7j0dhAkpj/w3r
         opYW//z6Ux3kaN2P3nVX3ifDPNx2z78HIJqKDMakZS8+Ew1ZIzXXlmddpo4txHDthX5e
         DoKh0OyKhokxPBcgii2zhq8aDwRcdcmmQDYwGQFWTgtxYqZeEsnn/AeXDwZX6gIOKrxK
         TNJun+TUD42Pn5odqKns4ZTdGi2E2PnlhTtY7W6NVN4LYO3HG7WGRCyk0oy7+OKQ9HNc
         F6OA==
X-Forwarded-Encrypted: i=1; AL+hErEiN5sYasq3dM/FXvx1tVGlGyYujWy9E4Dbyo2APW9Wvj3mNJTfGewsRBbrT0XaniZb1gZEd5OSD4P7bH9T@vger.kernel.org
X-Gm-Message-State: AB4q+uFjJideMBxl16ThDMuUUYY8AKTzWiXXzyri2kW0xcmoWLFnXOZX
	Z8mJaziY0IB/A/pl4eWhBXw7DGNTTMz42aYaCrsQF1ROzTPVfzysBFByxjffTum9REEIsyO457C
	WKwQ1K3yGwmzysUUv0otUCKj6415oZf4=
X-Gm-Gg: AZFdTZf+Mooz+q9St9ZxGsQDZ5spArfu7ItyO0cDNzHNRHPASpHotB6s4T+gT17iCO8
	dw3BJV/t4chOLdHvFUh5AIKhA0filrYoYpmRdP5+ZS5F3EBtitpydmYr9kAam6zPdNXlmiIV6Cl
	OfEnOp8kPdUQr2LOTrqmXrlSxoEDcoJSZFS5/LtoFm1UlMwMtBGW4CK8+E829JOlK5CyTaL8lJ3
	H3tUPCILV10ABZ7AgKnNnS27PI2aLLxVy7P1aLHWzPRV77fLAvoplnar4HaF3882j53RpG5TFmU
	0TUUdZEF9p0eA2xeclCjeTbT7xIerQ1xeMYNOMFMss4uy5ssGS+d6gWW+v/jA4unfH77C4WwqDG
	7Mv0tqakNhtohOyXYUT5QGPYqcOfnAWW2Mmtg55Nd9v/GQTE9j5UBSuWpaKGduuOYh2M7+IfX/b
	p7yGy0Fk955Ah6dfI=
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id
 4fb4d7f45d1cf-6ce613e50e2mr2195013a12.1.1797845279499; Mon, 21 Dec 2026
 01:27:59 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
 <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
 <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com> <ayi7OFqQVuUh2qcb@infradead.org>
In-Reply-To: <ayi7OFqQVuUh2qcb@infradead.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 21 Dec 2026 10:27:47 +0100
X-Gm-Features: Aa3M54piFoxEWV-PR9mQSzvo4KmsBlaLvCXEA8g75-x8THJFdEfZ_4Q1B-52ZXQ
Message-ID: <CAOQ4uxiJ98PWWdYXZCfXE-iPuCQ1x9h3RbE-ZN3Lksj-WP6vdA@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
	Miklos Szeredi <miklos@szeredi.hu>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 20, 2026 at 12:36:58AM +0100, Amir Goldstein wrote:
> > Unless I am missing something, if fs declares
> > SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
> > safely select relaxed vs. on, but also for those fs, we do not need to =
track
> > inodes for metadata updates at all. right?
>
> Not sure for what level of "all metadata" you're aiming, but at least
> for xfs, the VFS inode dirty tracking is used for relatime (and nothing
> else).
>

Yeh, the naming of the flag is a bit of a challenge, but Josef's descriptio=
n
in the cover letter and in several patches explain that it is about all met=
adata
except for atime, which is why touch_atime() is always tracked.

Thanks,
Amir.
