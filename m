Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338499;
	b=gClXmw2hjP52b9saLQPVRkglLfvlCFE0uzEckBo8l9H6oN9BXOJma2O4MMEDqXao71CK
	 rLSa6X9v5L59yDDFZhyr3zhV1dJFnfUGe6K0R9Hew2BwCCm5GQWRIq1TE/UDCmlCwuaZv
	 qlnuRXA7ulTzzVK5hOVJSyCLx2rnteARXc4d5WZOkpSLz8UST5cMQqZWqjN0v6ihbF3kj
	 4HdZPJ4hbJCtFjImppkEJq2TDOk8ptAi/DVAJ7aMDmdJq3ys2AjFMGokMf6W8B8zU5P+n
	 zEUP+ncgufDOtMy5guS4QBqGqYl+YgIOdcLdG/wfM0a/iQCsUX7LPJorejpXPA29ZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
	b=Lak4qX5XMuGWVxTRnQ/Cf772nbqnrto0p9gEJL18phoXLhgrcM1kO54123qZLjma2rVV
	 pXP7Wpj12RiZHa3RNExnM86sPq2G16idmhlp7sZ60VyDtA+N5yuts+kJiFpj26wwe9ztN
	 8fcjT7hitI95JRIBMuI/TaE5DVhCKiYbcC1rEGB/4Hfl0Ut/kEIP+i8YS1p0sOrzoKKXh
	 wX8JGGn3HNZXATfXZR/pg+eJHu6pUDWYPIzez4jSqJw3TZ0ImJ2NzXMN+wgmJu/deLblQ
	 Dz1eNDrU50hk3xOcXwnzkvWocvItWJwUPOTMBtH6Z6m62c+8vBLIE51uqufbQGlm+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F2R/WwQV";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B7606A320
	for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 02:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403B7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2R/WwQV
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so4319591c88.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 18:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338498; x=1798943298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=F2R/WwQVq4KiWifqUtP9qMfhJZfk9193kT5Zz+kj/XZCGsJebX0Bv/Ud+h6eqXZaNk
         LuD2cPYfielRiffP3qeMfX2aMhJ54djPIoNPf/ehAwCbTrGt03+9IzfzEXsnov2zuWpv
         wyHBiTlK4PEEbI+BpwTkPbs6QrQnXIUoKX6R5tP9SgPBRbGOKcrpzTSBvOZcWAg0m/7a
         sxTCxt0AEjAja4kACSG0yrGV5yaLdYYBZrOd9Eo1yPwH3vyR8a1DXq7ksghdi1FVa9HF
         QHclxgRpWrDgZ7mTx/axmBmYvb9nMpDxnbwpXPN2ttfC7L3MYd4C2/MttJJgzUrU7h6s
         9GAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338498; x=1798943298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=mJfZxAKsQnST5f9BrCRcnsZbv8wllvIoj94tO4WCzTi1hHv1UxIfHAGIzVviFW3td4
         GCIFwxR9gbxL6BTgK62BOC/9IFI3wqRruanMCydbt7T/WqT7KBPw9zUD+VUetOvkGXAr
         6ixNfUlfcTIbfyCm5kXip1Di2doqeXKeeILJ3ueewCnLqQUnMamgF3+5B54CVDN6GrVD
         1ixVOlEzpuOaUl9e9X0/N1n0ipByMGD0OqOBT2WoPvarZjBafHYFk4A3VE/l9wuJcaoS
         dmiRbfJy7EtMOJo3zibOZk8LbKPFt2kfRF8q/FXhmU23vKxzcrDV6IUKXloJU7zd3WVj
         NqYQ==
X-Forwarded-Encrypted: i=1; AL+hErEc2iENBc6q3pP2AyTkeJ5wjwgCScqnAsePMr86IMaiBOqGfvDbWPjeEsNcket34STnkk03D8egCp1cBFLi@vger.kernel.org
X-Gm-Message-State: AB4q+uHbMygPxeEw5eH+YRmliCCHAaUgs0W+nPWKcCbtCBSX2xpZ2Pae
	Ru7P0SzKqYZogxVnOJdb3Vd7ZUEhBdVaZ+yvqZYnoXU7DYnAGADfQeTy
X-Gm-Gg: AZFdTZcY3dahehP8zz0yY8EgEoBlU5hyXRvDUte95RouUAlKTM6L9Z+GHpmBtZS5F6n
	WoUr3ttn4ujWcMdvKbRnrWU9vOqu5+rSKUyMe3DwYRLuJJyOETBEB3e/K9/v1XhATfdpVTXu3bJ
	BViGzJeE5QA5VpNxqO+89GijSP0/xcr7FJuDIxUFVFw5sDKj4uPAfw9ljFknvTU9oSTQdSu39JS
	rsrum1Od92Syoxj7PXcKDDVEe04qioQ8OaNneVPfNXRo0aP95M96um4EPITvbRR8e0ZrnNtTFig
	7NGfTqsQHJOiaLRj2aAosZcHKC1wOFeMtqrmc4tQkhWo0jwNX+0uwltyhuSIGUZBDsoBcddOLZZ
	raHG/C4XsGy7W5OvdmWlbOkDBqsWt1eQOYBYe3o1tOCUG8eg1rdeQY0bBUa14CRE202xREA5Q5w
	E/AZPa5UfsdrdsEilQ0tT6q/2Uqg/KQj6fqK0lcJIGwA/ju428ufNdl7nLTXTHow+8sZilRbSMw
	h1Q4LSK5+R+IYuc3iPT6XEtDvDhn0VncIOCXuhKQUgDPOG3krE5kuL2YdVj3QQqCg5miwU8TrKi
	ws6UcZgz2hk5FDYH4o1UQt6H+iq3+a6J1ArDyWqw42MhIjTROjJCJELFPA4jf+tLLLEyOrb13FJ
	bhRN0KzaAZtYC0Qld0XfKPO8PfkSfxnnTPGwoaf4ZsS+R5pYM2NCD5Bthd4MWA992eUn1gSkK2h
	Rq8fBQPRpVcFyIVh9/
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr24214735eec.7.1798338498088;
        Sat, 26 Dec 2026 18:28:18 -0800 (PST)
Received: from localhost ([106.222.205.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm53413396eec.15.2026.12.26.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:28:17 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Sun, 27 Dec 2026 07:58:11 +0530
Message-ID: <20261227013245.4e924092c6-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
References: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

> No need. I just updated it.

Thanks for doing that, and for all the testing on this one.

Aditya
