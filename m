Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532699;
	b=V4N/J3NaMERWAgZvlHVyimOa+P3k5czaVJ3MwjNpb8fztjfUdWo2VKZBo+iox1xT7/A+
	 uEe/razEDpBrjHisC4WWiVioJoIvcI9n/0ZEM6KUlXqwhteg+SPvWS5qFueQfnH4uWXyy
	 QGj8bcYPZbKh7MRw+VVZaq2oWpppZn7vjt/vNTsu/BL/J4ll41vVFwzDi/Fu3KsWVlAcE
	 fVmyZ0vY8AWtFhlBjlvCU0kvadyFhXfTtGk4dSwXAi8/FvpZjCWulpIeSSiVvc5GAlDlt
	 O9HZ2aCHfaZ16KaxYubVQuYdrVoLBRVDeUpEDv5tHv8oG4ZAESObGjvevdYHV5oXXAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532699;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fnxr0ndV1nnckKa7MVDA09+TXz22y44k+By9qgayNB8=;
	b=p6V3PWvG1nHx+0RzyH+BY+5WYtrbEEI4r+li9uxveyayKUXu+LJpBzD2c0VcC1k+C99S
	 KgbFVVFtVlv0uckwGYEJ1KbpQz9MKI7TwsxC6yOsiJeV3mqsKMJialbUwSmVUk/Ltqh+r
	 9Gpspmtm4M6D+qelWs31rKEBWdvSNj9M9cAJj+gGrlmrinjzSvpDpe+clzdfp3RhHWZYd
	 MEiLz5TNmIOu2MBqjd6Fhd/UGSEC37CVJzoDP5CQna2SDnm9+jBbEtNlRuOGsvFUvbbrj
	 SH5pzBQaYy+HhxTT00Fa1odEBJSm6PT6i52MLMjlG7Tcp4Zug+cTwJ+m0D5K5st2bIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WKZg4D8V;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCB5606A31F;
	Tue, 29 Dec 2026 08:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WKZg4D8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=fnxr0ndV1nnckKa7MVDA09+TXz22y44k+By9qgayNB8=;
	b=WKZg4D8Vf7kfvvm7M5TLYJZRjL5+isps1zES4jK2/jMqoe6hUyajizVaKHaoJh
	HYsHC/iAQH2VI4vfQ38cNjG4mExOe2IDfwhXg3OX0qIPyuuRKzvyprYJamC5nyOz
	0g2dYDHnnQ/8itbL++xLz4k6u9JvD5S14SDDCjV4sUrzA=
From: Forest Huang <foresthhys@163.com>
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] fs: only set MAY_APPEND for writable opens
Date: Tue, 29 Dec 2026 16:24:37 +0800
Message-ID: <179853267745.3186645.13438375062951068437@163.com>
In-Reply-To: <179823131445.17952.11775095514365435534.b4-review@b4>
References: <20261225025644.1429379-1-foresthhys@163.com>
 <179823131445.17952.11775095514365435534.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3nxJFbjNrEK4VTQ--.16552S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUxRRRDUUUU
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8gZUW2szbka7twAA3H

Hi Jori,

Thanks for the feedback.

Yes, I found this with the help of an LLM. I noticed the inconsistency
with the comment in inode_permission(), put together an IMA test case
and thought it was a bug. I haven't encountered an actual security issue
in practice.

If that requirement is no longer intended to hold, I'm fine with
dropping the patch.

As for the testing details, I'll keep them shorter next time.

Thanks,
Forest

