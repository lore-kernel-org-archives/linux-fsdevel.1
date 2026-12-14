Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238848;
	b=OJF2SL4ned2IWLEuO2L6hkYhMGEPEIfIoBcjohcQCVXgQX+VH2TV2wBy86IjHo7huV3w
	 +U6u55YeOsVSqZADRY3QiohvWJM317VSAHmfkrpigw8JdvckhqEyNVOynPS23+ifhilut
	 QlznCDUrO5X6Qz8JKDpaMbFq1eJm/rXDuS6c5ihFM2/nCcIIO4PL6Y6ZmNAw41bG0lIiI
	 dTCdwS1a7IKzkFp2q0C4QfObnqeK7dGkLDkhzeaHXT8EnGcrah0VUrtOXQGTesyuq70oh
	 GHnAqqasqnLtrUtLVznO2dCHUkJHdQACEB7qkV8nYngSWZfJq6JM392Ihef8MekWmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=;
	b=OO3anD6paQ1emIAj9O1PoNpWsjSE8Nnm+FUNs7tLu83uWAQVFtIHEE064Jyn12+69dwz
	 LkS9uXpxzFdYhl64pYTT7duavbA/+OLdTucq9VmwxAl0dn0fs5+1T04DIM4h66RlT8v7T
	 mEGt6WwAWaURrrl98x9qi/SFPtvrn8957DtzDJkuBKUuf1izWhyxFu7E8FaZrvqWqyXM/
	 AFddoo/pyVVp/dVG9P9sNCOMWS+5GmN0n18YxEn0vUMPi23MHIRXHAbYPGvYFSu1H1JAG
	 nq59h3v2UBWDtgwAyKu1IpOWlhDs1AvAYA7uzS8QHF9n10U91MWlBfu1g7QxBETW52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgDxwMpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06A5606A32D;
	Mon, 14 Dec 2026 09:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgDxwMpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B6F1F01564;
	Mon, 14 Dec 2026 09:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238848;
	bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgDxwMpYgvq4qGvBwqatF1eelYeluuUmypy6VAmczYBl244aqTVP8O1+Mxk4Xyv7e
	 HfcYqTRtmr6+9ugaf4+S4uqQfamA+TRPqCyNcA0kDbbRd3GN/URg1gjVuHKJQWQXwH
	 +aGZxDROujgTTqfewCPYhnbvLM5MbfE1+VezFHw568q55uB6ezI74XH/Yowk0xd1Tl
	 CvG30IhbPxH4gcqw/UtJAmL+IqRPii4v72BpZB6vziHe7n3bypR+D8SoQNxdHCpbE6
	 9YyiD78RwxNiJ0aj2EravPOA/roLO0JbmFEEtAS0dmmmfs7pFtZd6/0Hb+7yU8Rn4U
	 6VTsLU5zyv4Uw==
From: Christian Brauner <brauner@kernel.org>
To: Xiange Pi <xiange.pi@intel.com>,
	Kees Cook <kees@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] exec: annotate lockless tsk->comm update with data_race()
Date: Mon, 14 Dec 2026 10:00:38 +0100
Message-ID: <20261214-tumult-fehlverhalten-neugliederung-9d900c9e1d11@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261124083848.1430527-1-xiange.pi@intel.com>
References: <20261124083848.1430527-1-xiange.pi@intel.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=457; i=brauner@kernel.org; h=from:subject:message-id; bh=iDSgMjJTXPhM4Zj4JaCveQsVl+2EolSqcl8DBvnRlk0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrH7A4/0hNKDPDNZzBjpwRm98Bo246HsTn1utf2 A8esTRhIUqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCax+wOAAKCRCOsFbVPuyx LRzeEADCIGmN8oZBdJ2O3+nXb0MLujZBvXF5LtpuA7pHJ1O82eWGg8/Qie/eej+HO5T4cdbFYMf UrGuBVZiUeegusiYcQuzDME1vtmWW0XDZqBBD4c9N0Tn0BvTU9qFyOQXH7XcypONIBV99HhheA6 laGLfoI1nsednwQmPGvwgbe1ky6Pq2KbnJtrjwZ8WM9QYWQWHpYbrZCQXV4xQlbjEIqko2j8Su/ YJl7x+3fmsvrogXDB8flUreRWjLJ7SQ//P6wsWwbAR3BcDRx3LdTc61dEqfgzT873UOeTGgJWDr amJy9s5O0Wx5BWonofAliaMYPelo+6oF9YamYxZU0jUkluXZrh/wuEq4k8eKWP91QmJFnVHSzs+ sOGpZXSxlo06HIHo0j+PSjjXZ5PZlzhIm7ZW5gc7CRyChcFRwQopm2dwkPhDe9vR79FR/AvKFK2 ezXoFw5MJv5NYVlug0PCk/RlV61L6gyuYyavd1V9+M5GFQYaHXyxuJGczXmSvLHamm5nPHYSzSx tkkISLptjzLsZak5XpY+1WSGy4GAQKee/pA88NLMCQPsJranPFm8vb9B5HPQAZY6KkDLyAZx3DQ n/f9p5sGDXmNO5LWFh19NhprIEe09dDVKyadypAiRNJKMEXl6f6HAEWN5tp7fDmyglOq9SqMT4b wgzyqCVg2Rj
 sR3Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Nov 24, 2026 at 04:38:48PM +0800, Xiange Pi wrote:
> As nearly all updates of comm go through this function, this covers the
> lockless readers without having to annotate each of them.

It doesn't. data_race() only tells KCSAN to ignore the writer. But readers
still set up their watchpoints. So this just turns the report you're seeing
into a different one. If we want KCSAN to be quiet about comm the readers need
to be annotated as well.
