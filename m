Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455706;
	b=cAaonXDKl7xJlOlm46tNZMREPhkotK8OW+g2NLeXHyVh5nb1G24NUCA6M0rpA5hxxad7
	 N2f9cS5N+KrKuuVVPQntBDRKwtgDos8n6r+TWnq3HxVHPTlGuOct1eLAR06e+T4REVeDS
	 GW+kWk4XW8gCPO0NudLfxRItHMa3z0U0WDzz+v9P/HGb8XZaXTbQC35ds4yzqRibxwvN6
	 icq/ZnMSJxKG7xTObLg8KNOhxKuAE0ndXm3ewQ1c13LMZ8fowbxSVo0+Goj7T7d0CYWAt
	 lRZH684FYmL+x4S2x6xdkpDCgemPx/1iREFohNpI72lW0drNvHdHVUQkFmDUdjdpBtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
	b=vCrDHaReHRGabCXmqOaLeyhqJT/aqHw5wcRdNvWrEaAJO2pWkn9GYnlj7dsOjxaXGm0d
	 mRti1VbqEAc/3s9GMdQWLOY5xHX2Ym6wtU1RsSH0bFwtdVA9wEICs5LMVNozJS8tZwdJ0
	 fpicdLkO5cf0ShF2/PjvGS+xqtyOFnrXM3BVjL9/giihMENH/45oGPhvOWg+zupmKWU+e
	 t0k89pJBlBj63PixqTPohw8gS1aYvy+8cHU8/zqU5X21uvincw4c0nnh6rcEObKe73jYU
	 60GA35Z0L2aoZOhleaXjKHwS7mjHs6FWIaey0pt0oRo1J9SgSb+0UnO01sjdV9hYH1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP+2WxEq;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F00606A330
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 07:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP+2WxEq
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04f61282dso10609915ad.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 23:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455705; x=1797060505; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=NP+2WxEqP01FOeSmymZjI9gYc87TNfdD35ZdMp+0+a7wSICQYnvXqhwuxFEHv03Pgh
         w3A6AqURS+ZSMPrcaFujqZ7Qlfp4/8P+YMa+teaPzE08j5KH3zpJnhxfdBejWfAAhbjb
         PKIiqtVfaAKYSM/Hlv8mKmNQnQFg7UjehjfTrVVMkcojOQKeDbeZ7/wc5TBSF8j05Iio
         w/xjI+s9ftY8UB4t6P2EdzoesHaZHMuJz68jzW+gxDF8qMayIhRK2mKjOB8UVdUFOXKH
         9CWq5OxHYFlfPglc4h34Okpz0McKgtuYq5tTiIaMUH04SU19mQedFHmP8i/H/XILzLFU
         ZB0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455705; x=1797060505;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=cAFCv01hfAnQsWxzIpG7Vl1c9k2P2CNLwvcjdziFjJ3mjVLYDb4m/0WpsOuHkJxIff
         S4lUJVY4HngEgnUcHU89IhTRs5to2oc9MFC/ZYpGtHv8dkpjiyLuTjELsz8Tsyrw4/NH
         W+Jg6dmta/EjCryZv7/EmaT5aJYlujipLHvEo5cxrM7AddNCn1xeo3pGgWCg4Y4dvn1Z
         f8yENU5jWk/UvfL0zw2jcXbPI60dxcKTD+EQXa9dNFTLU4LA2ZFiQRKAGO/HqaLlPxPR
         ZKlign/kl0KZDh7Ycw95oySwHpj+xu6SK7TyXdF6it9S9eZDbOL/xW/yUJX2/SkRBq4X
         mdEw==
X-Forwarded-Encrypted: i=1; AL+hErFmyNud2l+67yDzoK6DuCsksJaKTVPz2Wr58HWn6iu85mi1eEQDwdSX7nY5fte1L9PObA/sFsWqjJZ6y2Th@vger.kernel.org
X-Gm-Message-State: AB4q+uESduR4zKCTb0fJMkYPWOJweb60HDAzJrEJiJRamc/b4lcMz5Rj
	kr8xkYfQ8jI8mBL54/M/bM2+xNGzCYSe1SeKJbX5uy14E+34MZkLdccF
X-Gm-Gg: AZFdTZcpqCmvbrzHagjyvN+b+FhPjCAsDr0m2EMeBbysgQxwdgF/vI0lRRTaniWTs/Y
	lIl/UfVWpTeX4Q0nlZuU4ACnOgFUbw1I1JwcRobHZn6Ajm/QW/lH9YLVlPn/TNOtxuBfn/CfmVk
	KQTnCjdlvFplw8U6B7mQKaXJZJiqI8A0KvmUnoSC/sa8uBp/LVNR4D3TGvDHPjZp5qWU6Ey6NiE
	ic6P3QusYJD5yKnknB+OJpFc+FbhT5phCrQmA2Gi7HGIDJVvByvIrqfmbFvh86LN+Eaczt2c0Os
	rr8mOFi/O73dYx+HM3MAFAAYloOXXPDljbcQcuYwCfKRJW26EcVmspC9W5Q0LPvC+QIWKILnNqz
	hSwZ7nSloHWDJMmyzKH371kv33cGZAeh5NIj4MKCzWDxtp1JP5tyWf/0GH+qor6XFwgB4WSGNgR
	KxQGFHX2JZr4txrP8M2I0gPvGTFesghBUArXSO7noO0I17An3kSOaMYN9IpzHgV6X5NofzTgr2A
	K3LaVOR4l2PI5Rjc2H9idgp/2vmNUr/BrgO+DKiFeRFQ3UQ98lFT3kcmfiZ5V3SApZoEdnfBqQJ
	RyauzZtKS7laVypbVm0krT0TUqlDEbXlLhx5xkP6gvVVCFT++ZxKRf98RX0/x69QLnk2eFWC7r/
	O4sa/sFvFyXgSMOt/i8XhWOGocDzKpv+TAQ==
X-Received: by 2002:a17:903:3c65:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f1ba24e67fmr39667705ad.60.1796455705204;
        Fri, 04 Dec 2026 23:28:25 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm24240345ad.11.2026.12.04.23.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:28:24 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:28:24 +0000
Message-Id: <DNCMEDJNMXCD.WDPN1I2297KJ@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-mm@kvack.org>, "Lsf-pc" <lsf-pc-bounces@lists.linux-foundation.org>
Subject: Re: [Lsf-pc] [LSF/MM/BPF TOPIC] Intake rules for tool-found bug
 reports
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Akash Kumar" <meakash7902@gmail.com>,
 <lsf-pc@lists.linux-foundation.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
In-Reply-To: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>

On Sat Dec 5, 2026 at 7:22 AM UTC, Akash Kumar wrote:
> I ask for about 10 minutes of data, then discussion, in the BPF track
> and joint with FS and MM, since syzbot reports go to those lists too. I
> can post the script and tables to this thread.

If that's your way to get an invite to lsfmm then you got the opposite.
You're banned.
Don't send this slop anymore. pls.

