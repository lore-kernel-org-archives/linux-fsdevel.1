Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059259;
	b=W+dDNxEy/Pu/pR6hHS/sgiQZxNJ6yQqahK+Wa20boa7m3lqkoxD4mrFmvBk0/mfObtwl
	 Xw09bSyTFrZhycaVzZSTbIJPgEwNUjtgnK5gCNex0sIlTuLQ5Dt0od7mBoapP7Bg8U1B/
	 hSAxWImgb9qOzj3x0JwLLcx0zgUOZMXzn/sR27rs9sdqqTYXZbBbKpIVCXrazxdqnUO4W
	 pYT69GFXiMr9lgHqRgHmGisgctnz1Q5XbLzfFMYESMgPdLtAeideSc4eaqkbxmMOKBRH8
	 pYFYs55Zp3IT+Zu6QaKphmyedQr9C2a/ltnx648D1YTqWrFY1hSbKH79KxEXlt2Np2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
	b=pZLjz3KXX8KS9iBiV+wr1pDZVVZvhWyL+NLJfHjqlMYo1WAuhrGhpjeJUA5r11XAv9p0
	 N8Yn3+PKP9RgGnHhDav/Hx7A6xsQIm7kZmHbkApbCToU+tR+uhiDeQ9ZlBhlXO6EG25Ev
	 zZnxsoMDjsAeep84587Nx2HoUWF5S06rzJ9BESeAlMuFyDWFq9OmwTnqIsGlzkVj4JiAU
	 Jb+2NSPk0C6r61aNQSrwRTg06jQVh8srY+xj/b68nteeLayCbELijQd3QXXwGMMdsQQm6
	 HA8C17yMafE2VF0talPdLiUZdylyNA/TtnF84MS+SYPdivNTCxRvlExWFcOkzzQum9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgHZZOqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C8B606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 20:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42C8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgHZZOqS
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so960613eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 12:54:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059258; cv=none;
        d=google.com; s=arc-20260327;
        b=BhzOzJ72ZgpXI7/6FKKupNsGuYNysEybQTb8KRH1alr9XpWk5Pq39XdAol/qvGOXn8
         JMIQpHXccN2KKJKkJM8LyAOBn0IZT7b1QqywYxRmAYQs0HAEES+/fNGaf71bto+NtIX+
         Qxb6XzC4NEteo7BjVSfjOFFN6RY5+CNyUHQJz4xrGDwN54v2d26XEtEXD0IslM2Dh3n1
         egq08owWRMFHXYSynIslbkFgLOd6EDU0Hs54YqFIFoBm6mo6TbxEGWHinO6Pd3M/1SQk
         XgiJKfSKW4AZtCCje/JHggyuAYfweYr66danaCF5l2++6oCM2l5qF5FYHGpYu8CAhhY6
         pbhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        fh=viI4WeHsUmdw1DCWoumOy1LcUSSnvBubRyGG9QA+rh8=;
        b=UICZaowxXuTQsisvpNnX9gkr+Ya+Q/IvrIIImrXqvKhXvuQMqLwbDhHuQ6U95HNOJn
         HUBM1koiutIjD3OYIzHUYAcI6Wb8eZ46H1aXrOd6xoHH7cOQrg3s9K6PJospHdJr5KJc
         ux38HIR4gYzqDq6e0GyuVm/8Znpr9iX9iSS1Qi1QKheZw0iVgfiXJP7rJgR55mLxbc96
         2vqtVmZZkjLdI0s4wbO0VFCCKNFSd179DuRjy1XUKq3de/8zzsCeupZIIKebkENpsKXI
         ZuvOaes8O9wBIn6/jRqZ5c02HENN+IQSD6h6WOrKQRaPIuzLIF8Rwp4cxwyxctJjtLCU
         sT0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059258; x=1798664058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=fgHZZOqS+wX0YzHYm0G/lqgYXA34DeTLsG2glb5UPN/pBga0EcRdgfBt9dnujIvrEo
         xqV2EeoXzvGH0e83XZ4TgUz3V1tWxQa8Gwg5mr0Y0KyHF/R61k2lI4YkW4wwbtID/+zh
         Gn1LSrVim841yYWz5+sQYxDgHNSmUWgc6Vt1S66RrTuomBJO2cALXqjZoHr1t+ww4QX5
         IZqkaFgVKUQIf/MAQ3QcqZAn0zaqbYJjgIl27QHskF1/groqL38BSi1epH1/pgjtldLU
         hvi7sP+Sj0aenmD3TSQRTWAu1MZGKOkVSDPnoS9ceDGWtYO3wzSshiVty9gKDeUJC1HH
         el3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059258; x=1798664058;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U9Nizay36ue0CsSgCaCTFBd7bo3U/Tq4pqhRm6Ce014=;
        b=hHYEtx6oM0+IUjQCJQ6oIkobhJc6UBa7TmINVNFGEDch/7ociH0KrhgvQQxCmlpZOD
         D61zOPL1yI85IS9muIVPZjvY/ypyuFhKgpIQiduTmCVpZ2G7vhFIgCQX9FtIjJrq2lkB
         78XgC4d+3VNW2Is66Zql/FbUGkLFiKFM0OpA6IIWQ5+az5FRFFPFmqYU2dmvYnuQ88Mt
         X5k5wgd5sbQ+iV0xxgpcoIoSVbtXXofEYMdogMxjadzQUOvffxjMJ1kQI8H+5NXUSMRh
         a+Y/NjEsib38PVp8Nw9iIo4IA3+EeZ0eoj+T2ntZ3MLZEIkEd+cpuVhIturubxjp2FFm
         70Eg==
X-Forwarded-Encrypted: i=1; AL+hErEDF92VpZylXsp0ByEJmLQQrp7wLCKzvU79JqUlOVbHrWIoEs1WG5+BWVriIHK3qLSFk7gEnzsrZ2JdK7Kr@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxSwb4ExwSG5LdAfgJ1ETEt9RmFlJyKl1yXShwCxmE4FIh0I2
	jmMMukDACqAp1EHM41jMYO47xouLw1ryd/8Jkk2MCsoJqY1V8YYl+5vevZ7dPq325eHb3B8FeSD
	oS70Vqiqd56icl0T0J+oeeHG82HU6P2c=
X-Gm-Gg: AZFdTZfuizpsDdX51EtJ5+5UNgjZemuGZtm4Bv90wRhzKyF132OkgfhRcFktFR+wXnL
	SBtS4OZn3ZSCxTKkbuuBqaaOBYv/lP4SpDvwspo7FV6ARCPK02H/toySDk78KXk4ss1S6Z0CKhg
	2GrnYzBbgZbnZRXu767Lm+l+8ngUwsgLV3yJiB6fwJ+UkA8u3uXdhpVkFv96yES3yESCJauPpj7
	lp/VgF1jY18HVyD0IGD425OrStRYQcpjVBkqIXV/Kbxe7m1w5I5cUC8bx9PvqhYrCE2Xb1zDlQg
	4E05dRn6JAuwZc9+iHcW1uUivbO3M24qPFbBQFE0/ipugYZ1rdDtcR8Bx9vvICC6DhS1be8gqfk
	881pX1mUTw3vvSwJbirfCgk1jsynNJ9D4swU0wQQJY4XRS82vePLHgRre
X-Received: by 2002:a05:693c:2d8a:b0:38a:c23c:300b with SMTP id
 5a478bee46e88-38b27aa673amr9245508eec.24.1798059258207; Wed, 23 Dec 2026
 12:54:18 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
 <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
In-Reply-To: <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
From: Francesco Francesco <francesco149@gmail.com>
Date: Wed, 23 Dec 2026 21:54:06 +0100
X-Gm-Features: Aa3M54ozTiLLWXOokCnFdebPD_HPsGvxxdXxJ-n3nUQbbaP-ZSz85OKSkbH3Bow
Message-ID: <CAKUCg-ZYi61BsH-C8Oqd43pqx=gm3zkwNsxSeGfmkoDznn6hGw@mail.gmail.com>
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of a
 page under migration Attachments: clear_refs_migrate.c, fix.diff
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Tal Zussman <tz2294@columbia.edu>, 
	Paul Gofman <pgofman@codeweavers.com>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, thanks for taking the time to read the report. Since I have zero
experience contributing to the kernel, I'm sure it'll be in better
hands as a Reported-by. If the team is aware if the bug, that's what
matters to me.
