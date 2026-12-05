Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464329;
	b=38YOXswkrhQ8PxV3qiMpfNWSQkvJ1egfYvV97MSVvzdlPyJw5I7kXZ0ZOgezVU9lCELe
	 0AXx+B/nmwmJfKqzNlwO1Ne/N0wGKhbbm6BF9oTt/aOB1iAbhM7l7szm0LdiB0BMSJbc6
	 LujsyESsaREJClLttT4Gs+uXRrc9ZEaPwv6M0rPmDqrrR0Ti6o8+Zu937PR2XnH92x+/o
	 slGmE4u98SMhM/rm8ado88RFogACzLAvhJZcOFBvHxkkNn1X3D5KaD0qhs0Nd064xNcJH
	 /VabcK9ADCuItbhbfRnS5ngGh+fSXWip/8x2ZwcHbolmx85sk0RvCkxWPZioqbHxJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464329;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=eZdcv+ugNN0bKdqTTmQpW3u1Y7mB/LsovzG78qtsqf4=;
	b=s9tMj8uk1ohGJd0PAVjsi0nBsLHq4f8HX4+zTRbLLA8wzTWeCYyf6SlaOt8/F/GmKpV5
	 HDj2dIQHQesoiuPa9iaa2OVtWSnw0ADupDtVA3wo8s7YSboGOhM/GsAa1+TFMsIHqRmWN
	 UhfMbynEaRCpDzr6hRn5s5xOyDXCPT5744uxKJOBTNsgmfpQXkUJ7RKcVdc20vNLh0UjP
	 M60qZMB2XaMU2q12C2JpH52DSJIYKgdd8j50JuJWaEiA3uyegTkFqALHmWShI1WqZqmRs
	 Yd439rqnb2qlM5dipwvRUmKTmjj5MLeo3xvy4k5oaNTLi2mUmKlLYWgXmorn4VbmBcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51C7606A32F;
	Sat,  5 Dec 2026 09:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 83f3a086f09111f19a56ed5b684f684d-20261205
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO
	GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:965b7e5d-5fc6-451a-91dd-2a86f82e879a,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:965b7e5d-5fc6-451a-91dd-2a86f82e879a,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:e4d61694f9ba0069e796f95fa8a64905,BulkI
	D:261204154356E1F1UOS7,BulkQuantity:2,SF:10|38|66|78|81|82|83|102|127|153|
	865|898,TC:nil,Content:0|15|50|99,EDM:5,IP:-2|1,URL:0,File:nil,RT:nil,Bulk
	:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,B
	RE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_IBB
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 83f3a086f09111f19a56ed5b684f684d-20261205
X-User: liqiang01@kylinos.cn
Received: from cvdaxia.localdomain [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liqiang01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 2002423546; Sat, 05 Dec 2026 17:51:59 +0800
From: Li Qiang <liqiang01@kylinos.cn>
To: Alexander Mikhalitsyn <alex@amutable.com>,
	Christian Brauner <brauner@kernel.org>
Cc: Li Qiang <liqiang01@kylinos.cn>,
	Jan Kara <jack@suse.cz>,
	Seth Forshee <sforshee@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	linux-fsdevel@vger.kernel.org,
	containers@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] userns: skip id map lookup for init_user_ns
Date: Sat,  5 Dec 2026 17:51:33 +0800
Message-ID: <20261205095137.185320-1-liqiang01@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
References: <20261204064759.49001-1-liqiang01@kylinos.cn> <197b33ecbf0b1fb9fb941f38dfb26a068cbc4d82.camel@amutable.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alex,

Thanks for the review. I've dropped the long comment in v2.

> Then you can just take &ns->uid_map and pass it down.

The wrappers also served the GID and project ID paths, which need
gid_map and projid_map respectively. I've removed both wrappers and
moved the init_user_ns check into the six conversion functions. Each
function now takes just the namespace and the ID, and the fallback
still uses the appropriate map.

Thanks,
Li Qiang
