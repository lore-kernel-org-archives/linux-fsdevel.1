Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653326;
	b=PO4Ic/vLCPkBxLWiZJEBbXlryBVcZTg7lA7Ys5x36baNHtcmo2QxKbt2MVT4YKspbGTp
	 olO7SzcNAeDRMnhuCqtMhe2c5lBt7pnIG7Y25pXVCzS5ofFA7fn/SxW6MY5zHZwi7bhx/
	 clx4OLnwepbQzwvr2MYzATDD7AzsfhGckikvhXqm2kmfqnbuHT4lM0z5wBZHdXwWsefS/
	 7+BydJ9z7ZpRDRg2L4nHrovmBoocNc2LCs0rxnEtCggv2Uw+gI9a7vcpD2MxVVOYvPgw/
	 Sy1iAwFEVT6uWbbj6lJ8QE2L2bZgE3m+UBpJsE/rafmZBULMWejD6LkWU6ahHiXJOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
	b=MVraPXPWi/u4WbZVEn3SfbVArei01Z2vRg79ZrFH7iU+VcIR5j/f6U2QPnPSj9Hsv89T
	 fnUn+yHd102mJsP54f9tPlxAhH1qaXpu035gx7YgAGcvuJ/5DvsSUKsNMpSD5+PHGo1us
	 2A/RGOnAXt741mpOKygDS0FPBimrVgrxIuJz1Yz/mheNgvfgpx/abFDirEdID9vGXsWa6
	 saX1xrad9cVapxZLS9ug++4M+Vb6mn+vej1d1rSFBaWQGNhkh+xIvGKNpaG1iSpktNxKF
	 x+70Ey6GAGgOgglqKUrZn4tE4CfIUe6f6gzDWfI8SJYqOpAiICU/iD2cITCuz5d/MPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0MB3qq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36115606A322
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 14:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36115606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ZC0MB3qq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2714948f8f.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796653324; x=1797258124; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=ZC0MB3qqlUijQ0JqFbBtAEhzBHo6Nupu5XD378OxSMMvAWnRoHu3LjfL8tiSwTnSc7
         MctLNYn0u/yb/OQ/OFtAdpFU137azmy/hvi9sKa/G1wiiLF3S+1Babz4LT7870yjN93B
         cujM8pBMBscSmR0cYo9BCKZCBBAmld5r2WlaTuRI77j/dKuiis68J8cOzTAeiaT+m9pe
         PO4YdFtKGCpe7pUXy+0N8BHXVKOg5ajx5LlGtMyV/u7OelmwqL2FmG16R5zUO/QEHzg4
         8xZ0ax0AKfBipRLGDO8u6U48ovllbE+oKBDRKcXmpLYWL4XdKi9xK6CPx4j5hFr0rWsL
         uVKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653324; x=1797258124;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GT6YsvtxkCXEmQaPCLtPM7qT26FW78Z5iE9kft1E0Wg=;
        b=UXvhHr9RCPhScvGNrayYK2K8pyVYuQKhoty/UjmFOD15kA6PjcBHwcZzfL1XazxQMG
         yQ9ZQWaMv7NMJyHxYPIVoAuuJCdQaULkxsWdSeR2cn5dp9+F8MwN89OE4xExpSZUHUx6
         YWmX33RwS6nL9TgucOmyAr9feO3jx/2b85GeWutZVDO47JyEtquF1fSmns2db1Qno0n3
         aSk8YbuHhAzgPUC3XsjEegFbKpFb7ZU6GbuPxqcFyiIy6T4WQgV96NqEUe7dvsn6Exyk
         xvo658RbBlIs07isgH46HfCwy/snIg7rri4HoI0A+hVZhg87X0zn1QdDLbVDi9lcuEOw
         BBCQ==
X-Forwarded-Encrypted: i=1; AL+hErEP6+lq8eIQJrhvKthXf+6KL67bkbh5cQOMJN98lnogikZEGr4IzG39BjpLh7SybyMVes7+tOUEPUJTOpaL@vger.kernel.org
X-Gm-Message-State: AB4q+uEK1j2Fyq+i9lzY+QL5uVHxJF06P7kvjcQU+bk8AoT6H7HdHYs8
	sZS3nQInLjhAMR7OvAuzBOeUmgp81qyvHdLPB39MjLr6FrSY3HmGlF+oux/DyH3/6SuG
X-Gm-Gg: AZFdTZc5lqFx3yb91ezJJv5zWUgt2q1MVsjGdG5xO/N73+jL0iHDSB+TJprhvkH5wG9
	ARhl/QWB0JF/v+V5KBbKQRhpP4Wwu+uy2VpaJriYi07Vwxn03zrbHSbC5+gR8xR7YNY2iqLc/3v
	lHgeAlQLoWr6GyUZj7roDbRP8Ryqif6paCI7GqQxdQYwmrYamAWAhFScITPOxxZ/aoUOsN8YPyo
	P7wdrUn4tnR0lAZxYcmA5+tMINXw3yFAoxKIFjAtl2DsLSoafj8P8vv3NPn1Y3njntb5C7GL0pE
	VXAduorhrheulWWLh5f03JzpIy7h802jpXAl2G9zUxw320YYmoIblzRyJE0I6vE0/QrzVmW4Rs8
	049QmuTIgW3uVznekP9O3ePwwWpqEc+danGgm1IKCBYRzvpV59mInFuIsSABOE2L16M2a0P4u5O
	ly5zNxj89VxShLh65NQnzJeJ0Vb5c+95nX0IEPR493n2KvUEG5MW766ZgmxbcuIzV0Q3KU14DzW
	PrJzVqCc51ce9qY0CdHXQieH6d3Mp6Jp1CjknJtA1Ry7H+1gaJQj+srlGozL1V9ykh8yU+O4ngy
	SPCXTQTUhQ6JFYKrnfmpGNAmUsUIVvwAX5r3jm6BifkZN1ts2dNyhABCDflzqTdqTluGjgawXNf
	+nz54VVM8R+7gw4WRHF0NpeLJQchXzEEtjXbHUSag4Vyj3FhMsbVeD42u
X-Received: by 2002:a05:6000:2411:b0:492:cd78:7137 with SMTP id ffacd0b85a97d-4d1e291c3d5mr22472087f8f.8.1796653324438;
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:b917:6cf0:14d0:3cb2? (p200300cf572c2800b9176cf014d03cb2.dip0.t-ipconnect.de. [2003:cf:572c:2800:b917:6cf0:14d0:3cb2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm23709448f8f.32.2026.12.07.06.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:22:04 -0800 (PST)
Message-ID: <01102b0073f2dd4284820355b133d51e89279be2.camel@amutable.com>
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, Alexander
 Viro	 <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, 
	containers@lists.linux.dev, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:22:02 +0100
In-Reply-To: <20261205095137.185320-1-liqiang01@kylinos.cn>
References: <20261204064759.49001-1-liqiang01@kylinos.cn>
	 <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
	 <20261205095137.185320-1-liqiang01@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-05 at 17:51 +0800, Li Qiang wrote:
> Hi Alex,
>=20
> Thanks for the review. I've dropped the long comment in v2.
>=20
> > Then you can just take &ns->uid_map and pass it down.

Dear Li,

>=20
> The wrappers also served the GID and project ID paths, which need
> gid_map and projid_map respectively. I've removed both wrappers and
> moved the init_user_ns check into the six conversion functions. Each
> function now takes just the namespace and the ID, and the fallback
> still uses the appropriate map.

yeah, I believe you did it right. Sorry for misleading you.

Kind regards,
Alex

>=20
> Thanks,
> Li Qiang
