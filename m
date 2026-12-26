Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247987;
	b=spbaGc5WfXplbh8exTCKkgEeegESUR30DIcbTXAX77U2l4xkn7DBVDmf3/T+G7TGUJnz
	 kSmgJxb38513p7N45Aw3Uw7SkUpaoxjyRv3PK1p5vZqY15DbZbcA/SZv4vyKQVH5s7SCv
	 i8JuIO85X5lzuV9+XplPkn4fRASo2WAeDxx07r8/wRZ2LZH2mjvwRjLCNAYfBBkMpgtRS
	 Nrm318ePNY2DvnRSAp5f2gF39kNRwghBZpTcCQgUlfhGuMzr9VPDYMB2mbCJovlGDYOnF
	 RToMXGcux17GH+qC16HyLN7RzNffsyZGzj9dfs3Ihasr+MsmVlKaSuXzaDEtDp2kNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247987;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7APYr3wrS5yE0J81R7Ic+gdGmteZinselq1IHVP7+8A=;
	b=2laTZg4dGkD8MKS5CfvVXDlNlcJTkOOcEdjaI/w6hIT0dg7gS0xGlmn03izytJHZrBTE
	 cjsER1dY2L5Nmd1yqG9ugKEKdcMA7NZIh+er7wXYulO9qFKDBczS/YVBQnwSzosVarZKk
	 n7Ec624jm7Fm+HLMlpt09qewXbC4YQqnLf3/aeRzVVBiCRSAiH2vsuHnpAaeUmTk0wa0m
	 H1x7CoxNQSEYyURfD6QCVU373xBJlpUwtGZNbH1BAIMBsJNUk0skgTr2SGPKEoBw/E9dS
	 nWaJQiMEZFjVSUqBg7jLYBpEiS4Smib0LycGmcwps1AhkCNg7sGdlyofB4IR0j/Y4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=djIkzQen;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79EB606A31A;
	Sat, 26 Dec 2026 01:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=djIkzQen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798247974; bh=7APYr3wrS5yE0J81R7Ic+gdGmteZinselq1IHVP7+8A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djIkzQenh3EO9fyKyZ0McItWhKV3cgaqYNHrkTF17sMW5NBnFtSjIp55LJ2JoJV9T
	 yuU+iQlTaHuh/cRBbc0CAiHOtDSTF/jy+gYCUzXgmBh5Wn6c1ynCAFsoScssvtsriB
	 1rNLUexQMdY5aP94O6b6Cq0yw5AzRyxSGdqoO4aI=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 4E0A7EE2; Sat, 26 Dec 2026 09:19:32 +0800
X-QQ-mid: xmsmtpt1798247972t80ka6y0s
Message-ID: <tencent_66754DD8BA534817B1DCC81B37C9E08E8B0A@qq.com>
X-QQ-XMAILINFO: NWEwCzsFJJ7KBeKtscz8F9eyijSH8NOesIw8TMabxZqTToqDv6NfabvSjf2Klt
	 RXj6gPCf74BQ6jIKVrAmVSPYCxcPRZ2ZL22zihMb8abZD8S9+GJHULhles5uIW8AjaokWLyrvFPL
	 /c2jTMxOwSO2RFn7EL4HOUSyjI7sGAnk8XNmaoTtbQHQ4VT6q4bqvc/w4twyGzTZaRZSiBE9BS4R
	 7xFCANEDAa+KsEQQ6ibChGIq2Imab5+0AFtIUtb0PLNEbtnUCwHnutJ8KbxqcMbRn/XWcSePjz1c
	 VLcihmYN+SaFGo/x2SFRREQGcHe9jB0t3+7KZOfVUKlC7bxSmNBHBom2snme3kxSS2RYVtT7ezBd
	 kTRdcQMwbDaFHBPivDk6lvtovFL2M8qfoACoUPa6qrO22hkBvrKYiVQrmArQOEXggGwN5jSKb31m
	 GBEH+VBSAgIdVj4p/7nCvY8lw4tbzn4wZl3RsAZzT52Ji1GjngTsIjyj0nlE5qDi0SMAFWtIkuRY
	 CssOp+/PXtclFxZAEl22GabQ7aoPtoU93jGq7FjfQR4R920k9uFMvY5C8eyQ0gH9WJ/MQpo2UprL
	 Y7VLDpwsHbuW5x3ad2iGn19Ayj3V2q8pH83C5hdId+YFHwfl4Vq5SG4P+FQLSYtNTib+9WLFm1X9
	 QdzLZFlJxqxHDriun6vvcbIFxrIqzztMpmzL8Sg+hoObO4pEoUM0Fuj9yh98uzRKaFj946N6n2FX
	 6kCZxIOGuBp1KAzjc6m1EzlhqIFfesP7/jAERfLBJWBB5wYIkJg/qN2RcA21O/5i63h+GkBd31Os
	 wbotHRAwTof2J7hDco7Sh89bsPDUA0tCMALDhNH22iatA7hUCQeguHCyQkyZcPJCtguI66TU94Nb
	 CU5zYwLGAMij2Tp1/8lhM41prI/zHf9D/FygAkQEoG+87+Uq1YiX5imkKvMHcTO3aoSA9IvUuixu
	 evFwgXLLMhkD/DTUgTxhHynbgsyuWQh6LVUd/LNrkw6jCOWuYohoKdE+VAkmjw3FKnZ4kw9ffIRx
	 JG35+AfgtsgYsrIRu/VGUZKG1hCxdtqRuc5lpHRsf3VO52PJxB+LLWODynUwMzutNpB5C4qsBAsN
	 JEngnW
X-QQ-XMRINFO: MYTJVxP1dBxwtiABCNfZE0rVJLV6TFYRrQ==
From: Shuai Liu <847807867@qq.com>
To: slava@dubeyko.com
Cc: linux-fsdevel@vger.kernel.org,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	syzbot+0bd31fddddb14dd36714@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] hfsplus: reject reserved CNIDs for the hidden directory and in lookup
Date: Sat, 26 Dec 2026 09:19:32 +0800
X-OQ-MSGID: <20261226011932.901266-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1bf288dbdc3a178094167e7449b213dd2277be8e.camel@dubeyko.com>
References: <1bf288dbdc3a178094167e7449b213dd2277be8e.camel@dubeyko.com>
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

Hi Slava,

Thanks a lot for the thorough review and testing, especially for
checking the crafted volumes and running xfstests.  Much appreciated.

Please let me know if there is anything else you would like me to do
with this patch.

Thanks,
Shuai

