Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208119;
	b=QYjXG+A2zZ/s9+dgXRwysJsOWavvht7XEyph5/RfFV0/QMkL5llr4SJaPhM0cWKKDbcP
	 5/P4R7KM729FD4oPrb2aHONqzuyhciHkRcPL28tjsByo+/cKsnSzHU7Olig7Cvf2/sGrY
	 TS408GkTtxHhekpjqDA9acEkm/56gvMCvo2uWXo3bPtPH4zfXOBwkw/GZj6yQ2pBGHIgX
	 CaU0dQM8dN6F5rTnl7bcMIxgtydeIF9E2dVnsbJm7fD1EH+BBdwrRBxFm/IIDWqopk2pu
	 JwEX0M0kAfG8+WPpEPbMg4WiPZV4bqZBZsEzLfbZJHmgss1D2xW1uzihouqHQ61qupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208119;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=5C462VFBuoXeotAJUTeS/hpZLXWgP6lz1NskWJv29EM=;
	b=3Ehv9+DDOY+/sl4hMbYKOSmU+eoS6QJk0Td4ouxwX9edFT+a5uzoH10GeJ1xJvuhkRlN
	 Ly4rcoyPWAqSl2n4B7ysfmb6k382uHbXrdreC0/puaLbeo6pKTw0pMo2bp5fpSrdwOh+H
	 qaxr79d3ibCfixsDWwLTKOHpd9VIO5gXFOEP95yXyGzAzHhmT3VCM78/yYrIuZG9C45xx
	 EUWMsVGONqEnwMuih9Z/j/JKQD7YP6T2vWtI3uhp/zdPdwEasm5+vY0tCqhcIw/FAlTRo
	 8tnhNo0V0T2PckUDDXmwi14axgV3SxJofjZNH0DJHDg7DOsMPg81YrdqevN9HSH3sfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MJx7iNdi;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B45606A69B;
	Wed,  2 Dec 2026 10:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B45606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MJx7iNdi
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id C86641D1C;
	Wed,  2 Dec 2026 10:42:35 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=MJx7iNdi;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 2741A1FDF;
	Wed,  2 Dec 2026 10:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1796208115;
	bh=5C462VFBuoXeotAJUTeS/hpZLXWgP6lz1NskWJv29EM=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=MJx7iNdivH4sTW0IWm7KG88lJjB8aRL6JiHEGBWyN4AcCD3AXhWwIyRhn94A9unp2
	 t+mVzF2hG1+KvQMRZPoDJ1mDZIwhBjIEr6EnJhNWmns9REpnQ8r2BKb7pDwZAyhfBd
	 WPzx47wkfWlEe84zyI3ISajDXhIWF1ShRKx3MYeQ=
Received: from [192.168.95.128] (192.168.211.24) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Wed, 2 Dec 2026 13:41:54 +0300
Message-ID: <38da7288-3d98-4457-a3ef-ddf62f76d187@paragon-software.com>
Date: Wed, 2 Dec 2026 11:41:54 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] fs/ntfs3: clear FILE_ATTRIBUTE_READONLY bit when
 argument 'mode' contains write permission
To: Zhenyan Wang <maximwang110@gmail.com>
CC: Christian Brauner <brauner@kernel.org>, <ntfs3@lists.linux.dev>,
	<linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>
References: <20260927180359.3867508-1-maximwang110@gmail.com>
 <20260927180359.3867508-2-maximwang110@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20260927180359.3867508-2-maximwang110@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vobn-exch-01.paragon-software.com (172.30.72.13) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 9/27/26 20:03, Zhenyan Wang wrote:

> When creating a subdirectory, ntfs3 inherits the parent's
> FILE_ATTRIBUTE_READONLY bit unconditionally, which means if the parent
> is readonly, the child is readonly by default.
>
> When argument 'mode' does not contain write permission, ntfs3 sets this
> bit to 1. However, when mode contains write permission, it does not clear
> this bit.
>
> Fix this by clearing FILE_ATTRIBUTE_READONLY when mode contains write
> permission.
>
> Signed-off-by: Zhenyan Wang <maximwang110@gmail.com>
> ---
>   fs/ntfs3/inode.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
> index 0c9bd66..6717563 100644
> --- a/fs/ntfs3/inode.c
> +++ b/fs/ntfs3/inode.c
> @@ -1273,6 +1273,8 @@ int ntfs_create_inode(struct mnt_idmap *idmap, struct inode *dir,
>
>          if (!(mode & 0222))
>                  fa |= FILE_ATTRIBUTE_READONLY;
> +       else
> +               fa &= ~FILE_ATTRIBUTE_READONLY;
>
>          new_de = kzalloc(PATH_MAX, GFP_KERNEL);
>          if (!new_de) {
> --
> 2.53.0

Hello,

Your patch was applied, thanks.

Regards,
Konstantin

