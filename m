Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796460836;
	b=2sRuvm+wFlkHC5D8GlhoEhDV9I5QHVr0ORETVc2/5gLRBrTbZf/8cSIKZGpXiZIeij/i
	 bOWveHfdonQmJVwg9JGrLVO8Sfebb5GBW46KLx99atIhHfvTPnbSlq0nEvocc5aPMugxl
	 akugIFzwolu7jtxtr4fDS013ZSz3R+oxqoh5376oBB4T6MP1sBCQY5MScMOO6cE8mLbGv
	 asqzWqO0oo3I7RHuf4bHiBFcyew6N2cm5ef2cWEiBX/3FLK0bmZQMd8TdnkGLqDbdnSbt
	 ALUCbLfv8vvPmkClHgGRzp8BvNne95rp9YR4toTJsiiBmwY+//RGqLiGvlMCwr31rDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
	b=CVQQkt1Vcp3wo52KWaHfXPr9JtxleffVXBYVBs3J+8oN+RtdFZh539B90A8/6iz0OT4Q
	 4piYusgscHcc0NXalrtgYzglo2V7lRAqqDV2JnweQ0Rc1CBGacTxr0zrBsE3zvQsSq1n6
	 v8htbXk/lKGElJ9bnLi4BRkRzvmi1FNnDFRRqWXjdeJi2C26Hx8uh7kUZEuu3yQcfvJDy
	 bMpQBIiXKfr8D9LehoxFrt+7wUDXIcDHn/jaOvX+lTOeg/LRcuoyRWR7hJ4iDHZrSoAN6
	 eG1b92v1B2/QuVWmVETlgZh91IwFCsBot/Xv1saXvsjOzDO77oHTvtlV0c4k82QNg6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCF6606A332
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCF6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSmHDLLK
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so1127605fac.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 00:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796460835; cv=none;
        d=google.com; s=arc-20260327;
        b=Cvn2Z88YOV9PduFDMJpQX184IIkkYG4lVlHBDQBTtD9mSXUnzb9lpyavMG3htFzMig
         y3iBJnvSjg9P21PNZb9h7RF2bD0s/N4ng22c1nzrdYMj6iDTJq3r2rwcmhKO9WcftaEa
         qXg+kKUmegZQRU5vP/6etyiQNt0j40Ce0nHGM+cJiSyVaTKl66NZR7+8RIW8ESoLdAlY
         OU9GbTZKw4Nas6EPSHtRcOez4GI5sckc1qOXSe8mfsNkCXQWtnSxAh63ubWYS7p4mLMm
         FSkNN/jaQb8r+rCLDuYE9abyhgjuntX+8WZ7gwFevXTYpyuxvKSXCuk6A9n5DF5+BejR
         Rsmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        fh=R46lk0HjXuXMCwFQQTcRLDxZtH6eaX8izyuR5q/qyk0=;
        b=SHsXf8AFxPFhUBKJIPFoLwwaDWZNa0DkG3PkvXmuXG26Z71iAbLgdXMM6gqMKGjfDA
         zb3bl29IncLjsgF4bQfG8rcDs8EU6evAudPF/wsc/eZyVsOoDKkhzD5HLYsXQ6ANl9tM
         +p/Mr4HrK5DBpzd7wwlaOBMzRegOL8iRsmGy1HqVIdtTlxO3Vb9PlCRjpBz0ZFIkhFlE
         Fz/6SCgBHWQv8D1sdmfzZoE8PvSv59sk/jqW7g5p/u5w1g6LXDVDZF9LuP3hPI/xs1mB
         kNCnPcU6ASCydrYaEwn72vp8bDtH958EexEA3yM2wu9CRXauo9ZtN88KDZ3Rt7VmpP5L
         2YSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460835; x=1797065635; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=NSmHDLLKNMp1ponK+o9XPbxy3+YaFoJ9IDFXxlFlcJPpItyyuFbheDWsyyQqe4vLad
         XKW6fACOCf00kG4p/1AAwyEKDVEbdjFs6boWFSDSdk89igh28Z86MrjRzcL3t5Vw4ssO
         BZ8gjsP53Z0q0sRMi013vHvP/aJR3QoX9YKKods48pJpkRWhBz+XuOx0/MXER3AszC25
         342VIemswmLqSt/HCUW3qoMVdr9NGSPG631czBQi62Uwg7NwSaSpVjShcKttuIziGNzX
         nOeDRRJzoZuYVBchyFYjSwHKIiHpkcnGOFflk7pA/eMqzrrM5z7IgyJ+qLaBk3Vs9jyS
         WsSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460835; x=1797065635;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kNUHvVwdZlej5OcBLzt1k6R2VqaoiLHjiQ5V5+3zi2U=;
        b=dMNPuzXPEcwuTFv+pJEYYE/F+zXU2cjvIAPSRdoaFBQdyBpltazlA5W4o3k/n7ac6f
         Z39FIhNub4yVRAwTtCB1EFx0UiVOZMzvClE140kNwgl1cGjgNUPiPWDtnhHst/9SCFhy
         WMaliKlhoENkjbvZe9e4rGgKTNBPOTIauqWe+lBGZ/xkkaBDxZgvrtxqVsIunoBF5/l5
         vjzqKUowRbHRTwmGY6YjorRa641CcXRcOsV1dlB3vMHDn/anCHzGu8bfq22R6ZQngeWH
         bXA1ItMmt6WsnanrML4BcCJQT0Xs+VgsR6F4C3v2WU0PwliyzuI2A1KvLeuGhBx0u3Lv
         23EQ==
X-Forwarded-Encrypted: i=1; AL+hErHT+7AdwbkjUYo8fj+ChOprrjVr1bUIiVtCS1v53LoBF47MfteY4wCiyjE1g48P/BqrHXbQVwgLyRrIPO1o@vger.kernel.org
X-Gm-Message-State: APuU4Z9Iqo8+i9ku8+vh7eUv3rHQ1sHB3C4KR36DpcOCNiu08E0E4Awx
	wy6XDBxp1CuzbfzofJIVzSuSPOzKJlFDr4Y7Ew+Uw2akf7XUxa30BlSWpvg+iMmAJpWb7HDiW44
	ejCWfOOWK+TgFsxMK/UvDl/pnGR7PyQ8=
X-Gm-Gg: AZFdTZc///HDO6dpHa4lMGQJLL8ji6S8zccAvxUeR3z2kLRUGQhFBLDkf1FqWzFGpPM
	2Nr325DdfnthLGcLWe4hcqudxNq5D75deveV3fYnMPWZQI2YUVO0cxIEi7N90WZ10JxssglPpkJ
	zBUGp4qeDnMGlDO2Jnoca3yXXGDq8ztKq/R9sus2hIpZmpOdZXePMVEwGiqFzzN6C996JuHH0oN
	vPtEWVl6AbOhWVd16Ns7RdUVtOcbYhJF60IirTKDLUCQ684HI4f7V0KMhxrYde77dqFD5iDD08e
	MDWPuPHjhmOFykSCV6WwHz2vwSEQB3Dj6xae7+WAxgaNdN7IsEfymxZgIC60a3vstE74VyfQaTf
	c590LZm4u2crjRtyNv3yceamO1zRi6cXJ0b0EoPrxpVqvbAbKiPEgjUwI4HUjC9egK/bHxhmKym
	ZH+e2J9/EMHZgna/aOTJ29f7B7Y1WaK6NOE1mYntVjBHUIEy7TH10=
X-Received: by 2002:a05:6820:80f:b0:6f7:7a4a:9d6f with SMTP id
 006d021491bc7-71bf209cbcbmr4009474eaf.47.1796460834890; Sat, 05 Dec 2026
 00:53:54 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204024948.26010-1-dennylin0707@gmail.com> <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
In-Reply-To: <c17e09734126f114317e0dcab9b94597769c7876.camel@kernel.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Sat, 5 Dec 2026 00:53:44 -0800
X-Gm-Features: Aa3M54pv-Aue4gj-FgRg7lIf7MknySlknJ4ngp0N034EyqvGo3Hwwz6pIFDzN6E
Message-ID: <CAGEkeHcbOrQ6bqFmgyY8NcH5z-gSPN2rnxWzcCeeQ3cz6AzCHg@mail.gmail.com>
Subject: Re: [PATCH v2] filelock: don't hand out a delegation that is being recalled
To: Jeff Layton <jlayton@kernel.org>
Cc: cel@kernel.org, alex.aring@gmail.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, jack@suse.cz, dai.ngo@oracle.com, mjguzik@gmail.com, 
	zhaogongyi@bytedance.com, rostedt@goodmis.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, linux-fsdevel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I'll ponder this, but for the moment I don't see a compelling reason to
> do this here.

I think it may not need to go in the common code. F_SETDELEG could get
its own lease_manager_operations, like nfsd: lm_break remembers the
inode in a bloom filter like nfsd's, and lm_open_conflict refuses a new
delegation on it for a while.

Two things I'm not sure about:

1. The filter is shared, so many recalls could make F_SETDELEG fail
   for everyone for a bit. nfsd seems to have the same problem.

2. How long to block. For now it is 5 to 10 lease break times, since
   vfs_rename() can wait on 4 delegations in turn and each holder can
   let its delegation time out and take it again, so the block has to
   outlast all 4. That's probably too long for holders that return it
   right away. Maybe only a timed-out delegation needs the long block.

I have a version of this working here. Does that sound reasonable, or
am I missing something?

Thanks,
Hungyu
