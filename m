Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798130535;
	b=jqnUBsyhRxY/lFkYpTirtUe70yVf8v5e76j5OVk5RXRIXx0T6dYngWNpK7vX+y/VVq+W
	 VCcvRlMI0uix260S5jZucvWG8O3I1FL511v5eA8tzJxsd26oVcRmJv/4fisMp6tFtW5ks
	 GwZ2TLdGX3qKPPczbNKNYBJGC2L4QtHy9cho/PxLvWZizQWfuibYOJqDv/GbTs4puowMW
	 hs5ebKZVFgq6RuIy5TlzVmVl/EFZF6z5F2/7ErZ3Jg50B1o3N1D+QgAoWRjvUoSZRYAL3
	 zvS5ixDt9QdXfyAlpmDT8Xqbg3loGr99svkOJX5i8R6MQDlFhzvMkBPp4nqNphbKrUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
	b=jmZYd2uSCG8q+xbYzGS6+a7duIzYQe8iMPaWr4WjmR6jAuIY6v3+eCafUi1F/iwm+Qiy
	 3/M8mc4XChTPmgcnuMauBudEUNEFsxMZ0+8BS81rigzZlPSFxVeZhoOFmeKVheNUqLjV0
	 fn7B6yVhpB8XD5TsHgs4y8EVbGgyBJALCz379M/R6XndDMzZ4KsRbDFDkQ35s6X6K7OWl
	 Y/6u0ybY6NUSsdCGkymBegouKDcWDQzVO0rdu3sySdkhvMb4UuKlWEV/W0vGhAjfU/zsG
	 FRage+TZiPA+w+qbwms/UmgyyRU7GHLIMWmI+rA9e1B828oA82HJY58w6W3KiY2OFQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhCC91oA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35531606A31A
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 16:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35531606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhCC91oA
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4168547c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 08:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798130533; cv=none;
        d=google.com; s=arc-20260327;
        b=hF0hiOKt73TJiXIkl2RIkGu2+BfSsPwuEA1JDvqFGMJPMHXX4fCRKl869X4gtDzgpy
         0UtV9IPUH0oJLCBpxi/Grb/xVlKkc6a0wGW4LIr3fartNs8pDoqiSeGnkuVAidCpyGju
         ellh5Spo4ZOpT95I6GiKxVPG5NTfND4S5t8zaOat6mApAxocuXWZ/wFUO0Dp01HlT4Ey
         9Cmj5BPXgAaWxLncNGy+351XkldUkHIRqY4rRUiV2AqZWck7FPjUYS8vSa25aPNn4weF
         +xfMz+2SO51xURXodKBRoTnvzUaN1R0vU32QYbSIAitEkX48kXf6wK+GV4N4gxTViJ1r
         6JHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        fh=K9OLAhvQmNi8tWIlSmaqRMUPOzGNR+9/GbaqPogd7/o=;
        b=LFUYySTuFE64iJ2R6F3xhdU4CNngCLUoqj3Q0O568h5WIwqf/PgJMm8UHdSzYZMlQi
         6cJVhWLwy76ugyTQiSlmfwmfNJ1PlQVguuLlRIRwzwm6QQzYA2K8QG4BQjxQAnigUqt+
         wDS/4AJCmzJArUCE3w/7GwWZIYpNSxImhy7EyGjehNZ7gsBeT/wTPjmvTweUV6nuuDta
         kyU9dQAW+AOcDv1n6Pa/FlTTYVeOcqzMUE8IaXiHYDtBXFIic+mdEDFKjexG701EJetW
         ZlbNUDbUr3KpGQxNm3h8W5v7GK1wfgUTBgdJR1v8Xc6IIHN/vLmHUhxTKTUMbGXJOvdw
         Ldjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130533; x=1798735333; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        b=lhCC91oA5+kVX01BOURy+TTWYicgbixrA/ooYB0LiN1G6JGkm1EbV/yie/1RmcuUZS
         VRchH/b6xpm7jmsA5pHcRu16wLwbiErAZIlmX5USvEEAYDP//OU/CrgSdjCI+UF14Gex
         UA3Rx/nIxu8uNyJvhFtGLV9J+Id3SbYdlr9o5H0kn2rMVTWfh/Ssj4Wra/BZ9u1TCpyW
         J+Ys3Ys8+kU/yeeAAiFtsetSjw2PaR3AEktpQ/SsNTTs/DBsKtGxRRbOaM3JhsWiL3f2
         Ihnkq70H47p2EJQl6hllzCT77iNDZAqpsmgmgV/70bs+Sl9p994xgkg+LN95dUkXmwV+
         fb3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130533; x=1798735333;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UvPi4hzSrxA1OEoaMUc/GMBjWK+kodPge97bjxed/Y0=;
        b=l76p1BanwqQ1BPzaRBriVO+sNi443DGZI7tb83dlz9u3zTdla5UukuPJUPNEv5l4m/
         pOO9XfOzdwsf4BTtdu+2MDZsGmknofSeCpqZAaak4b058vOu+eSF9hvhZiVJAZqhE8oQ
         5T28yld7FbO33oHEvEyRCmwDaU8bFjUISDc7e4UnfMBnk2V+fPYM2gEzpMlfV+feDuXJ
         zeQug1W0BZhezTKNoZiO6FB94b7Tv6HGWoYKWN+ysMQC0DJ+iGfJJdkOqJSKtsnmvAVx
         KuUXXAh3dmvwbBJCkwPmcT6IkoPF4p1KfVfjk4hK8jJ6hvMBfiyg4wtUVr2PGIE3E/A5
         Bc3A==
X-Gm-Message-State: AB4q+uFYLiBAj+FBa8vpyJpRwZyh7+SkAuANxbQKjvfe/ef/37pIifey
	Wt+7wvLGivfl3rZC+eSDbdaDjqvuMRrmqSZ/iNGayCp32sWTcu5uGkyQGF2FLBFQE2/RjOYL/V2
	a9HIZlCAuamjMR5sAC1fnPghDvvTrDwZ4OA==
X-Gm-Gg: AZFdTZek/8uq8nR4sk632afGmOy9MY13SClojVzcHrUJB5v6KsqQHT+7CKz35V41/yL
	KCQzGsWXNwH51/D89mouws/Z01ugc/9ZQW1DZ9MAH1dDI91yuQJ9/EcLuxLv4LlumgAvrU5Bb/m
	Ue5FaN2Oaj/wZPti/7txOSVU59kW7oB4Loo7i6NKsJHJPQKbQqxF7GO4t4PmT38CmMfHYaMew1e
	Ak2kvdtQmU4QkPxEQegh5e39xOhsI1vWWKl+yNKIMArFXoRnvq+FhEKOLjuin0g8ymEHbAQrsv4
	xqbMJs0cDIle831Gi7J3nJgj+aVovqjiB324HYKfu+mys6KVfF+j4wWi4KWNjZF1V0W99jv5pYY
	bCwTy1TWlckqs8Ix5+bzJD9mcncG+w3N1oF7JQCSBMGS1UocuYTGW8VLeV5K0LvPvLWBsm8G21e
	NXxpwRZM/2xgsbT71MIP4Fs1F7w8v/q4+cXkf7Ybsqg5HHBHpDRAP09Zniv2sWRvSJDS5KE59v4
	qnHexitDXFT+RtMQwhe6XNgyh97NkUl8+kuXfh6mnumzuxtvTPQjvKMMPCmOsBB38+eEl5z
X-Received: by 2002:a05:693c:a794:20b0:385:3595:5e87 with SMTP id
 5a478bee46e88-38b182a9ed4mr8695101eec.16.1798130533046; Thu, 24 Dec 2026
 08:42:13 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com>
 <ayyjDEJJhjoPO9ki@hyunchul-PC02>
In-Reply-To: <ayyjDEJJhjoPO9ki@hyunchul-PC02>
From: Victor Probio Lopes <victor.probio@gmail.com>
Date: Thu, 24 Dec 2026 13:41:37 -0300
X-Gm-Features: Aa3M54pPpXWSUh83AVJ7W9QXlLONP1yWy1FcUpqTJ8srYz5MvW3-_9mlsU153sE
Message-ID: <CAJMVJtSuhvZM_CQYP6RqPMYb7daKQdxfU3XZ8csWsjcX2FxF0A@mail.gmail.com>
Subject: Re: [BUG] ntfs: RW mount stalls for minutes in ntfs_empty_logfile()
 after Windows use (7.3.x)
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Hyunchul,

Thank you for the quick patch! I built it as a module, loaded it and
tested it under the same conditions, replacing the current NTFS module
in my system.

I am happy to report that it seems like everything is working as
expected now. After a Windows boot, trying to mount the NTFS drive
(without any workarounds) only takes 58.60 milliseconds:

> cd ~/ktest/linux-7.3.9
> sudo modprobe -r ntfs
> sudo insmod fs/ntfs/ntfs.ko
> time sudo mount -i -t ntfs -o rw,uid=1000,gid=1000,windows_names,nocase,noatime,umask=000 UUID=D634751B34750033 /mnt/data

> ________________________________________________________
> Executed in   58.60 millis    fish           external
>    usr time    6.16 millis  511.00 micros    5.65 millis
>    sys time    3.65 millis  150.00 micros    3.50 millis


> findmnt -no FSTYPE,OPTIONS /mnt/data

> ntfs rw,noatime,uid=1000,gid=1000,umask=00,iocharset=utf8,nocase,errors=continue,mft_zone_multiplier=1,windows_names,native_symlink=raw,symlink=wsl

I repeated the test above more than once and found no issues. Please
let me know if it requires further testing, and I'll do what I can.

Tested-by: Victor Probio Lopes <victor.probio@gmail.com>

Thank you again for your time. Happy Holidays!

Kind regards,
Victor Probio Lopes


On Thu, 24 Dec 2026 at 01:44, Hyunchul Lee <hyc.lee@gmail.com> wrote:
>
> Hi Victor,
>
> I have sent the patch to eliminate read request while resetting $LogFile.
> Could you check it?
>
> https://lore.kernel.org/ntfs/20261224023438.2840822-1-hyc.lee@gmail.com/
>
> --
> Thanks,
> Hyunchul
