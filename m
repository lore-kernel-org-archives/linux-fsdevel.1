Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874494;
	b=XQswWWFRs7j2NIGEdO9bTClo9Q28HLtIrZunKU7SuOvwLXncspE1gfOKetFKBX4j84fP
	 NLTYSoUjxdyM/D0O9bwZoYip0hYd1hmrXSYe9EivOVtlEx2nHw2oV2IHJGc6y2e3yiLc5
	 513JHB9NlYnVBTYAYWtKgQX6EhOT9n8uvzS2AY2x8y0bzm8ABqvfjb5+7FXOtIXtpfGag
	 dMhaza/kfcv4n8p1aOxFRWdVJc6uPUk/9hL8yMkqsDDlfz3FO5kTcDBv8qAliUPDZf2gQ
	 jYeQMGOO1ulsCqNxHiDogLn5/ES+8kTUkP/PYYm5jyEqytP2wXGboAbLrakzeThu+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874494;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HMeGFT1sgqriw7ncj0urKlPTSPr13jZ0wdve2rIxcLM=;
	b=l9hkqvWHXU5cZCn7WVGHn42sh8bQ62Nuf5EjcGKZ/3Gf+IqE3gkWxbBpJNIAGX002LjC
	 D7b23UMv/RCeiFhobOCQBWNO8sFu9nSMBid+zjavOEsZyfaBnzrtEaq3AR54/3N777izF
	 2EpYOhSBrghi3U7kWNDegEP29QVTypf3OHl1BDPW1CwK/GsvoTwylGhWBe9kq9QDvpEbm
	 2V+ivcjvOzJWdjxbfUvlUck7VS8jkyRHlJvXWCotmtmvw2AGfEN9RjKLtfevj0uZ/y1qT
	 D+43l8YH/3N24wkYur0yUENiTXiv+6hInOvzzWuEf0/AbnMWAte+InSDeG1vQSsalGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z4uIyZRG;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6DB606A31D;
	Thu, 10 Dec 2026 03:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z4uIyZRG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HM
	eGFT1sgqriw7ncj0urKlPTSPr13jZ0wdve2rIxcLM=; b=Z4uIyZRGSbew6KXDea
	JOolXjpsSdb6KlYw2pNsdRntvz6EEpNcbPwf7PKWUP6NffyWxwZuDXSTmMnIld0U
	LE72bOKhRpCyr/omyBauhIP5M9zc3iE1FDXfVPYj8HYoZf1jXOJYSLDBoFE3Jo/O
	hknz2llO6aaKHfTfYD7F1CSBQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H4btIBprHdudNg--.41985S2;
	Thu, 10 Dec 2026 11:47:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH 0/3] fs/ntfs3: validate $LogFile redo/undo data ranges
Date: Thu, 10 Dec 2026 11:47:52 +0800
Message-ID: <20261210034755.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3H4btIBprHdudNg--.41985S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF4fWw4DCw1fAF4kXF48Xrb_yoWDWrb_u3
	4kta4Dtw18XF4DKayxW34YvrWxJrW5Grn5tayUtF4FgrWDGFyktrs3trZ8XFZFgF95trs8
	Gws8JrZ7Xr1S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRE0tA3UUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g2k4msaIO2BsQAA3p

check_log_rec() accepts log records whose redo/undo descriptors do not
fit in the client data.  The replay paths then read out of bounds of the
log record buffer; several operations also read a fixed-size structure
without looking at the recorded length.

Patch 1 validates the redo/undo ranges in check_log_rec().
Patch 2 bounds the fixed-size open attribute entry read in the analyze
pass.
Patch 3 rejects redo/undo data that is too short for the fixed-size
do_action() operations.

The issues are reachable by mounting a crafted NTFS image that needs
$LogFile replay.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org


Shirong Zhao (3):
  fs/ntfs3: validate redo/undo ranges in log records
  fs/ntfs3: bound the fixed-size open attribute entry read
  fs/ntfs3: reject short redo/undo data for fixed-size operations

 fs/ntfs3/fslog.c | 57 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

-- 
2.53.0

