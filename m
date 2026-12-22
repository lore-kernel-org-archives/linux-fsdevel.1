Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959322;
	b=Q+B8ugi12yq1JrNyRmN64zosb/PD5izTTuz5pSLwSPY/4ti27gLlQK7IJYnVn6Wc2Vfv
	 j6SkCJyn6/9WfsiAgcclOkT9hjn/Z1Lb26jlNqs5XFEGF4xRa1juEGP6x8YRhzTL4F+5u
	 NN2nR5MxbWTFBVS73EiWkrgNc599lBDn9MUxiYwziHNqKNUVxuK6jYHUpyrGBmyp7oh5d
	 1JIC+MHy9l6EeV9HsOKybfJWPVWHTb/UYE6UF5+KKxNBOPyOggKu6AGzqZ04a87zXRvEv
	 iWNfxRjbOHAkv5/i82/zlLT+xH8dbXJROb22LS/30AG7qnBRRyzky9e6J1xZP3Hvomw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=oLBF5dZkvmqdolplLOKhzdy5PqsWk6qUxHQX6DmO4Y4=;
	b=AkKmKXazVtkxM9OhUEObGSvnwxwf3XviTH+1JYDbB959C/0crvp+wkcfL4vqSyRBeE5e
	 VlMUPrNBXGYUTH2/k3da/28CdGHVNvFG7jGpa5ziwgaWp1XxGmQTKMeqc3g0rByTnpRig
	 zlvxq/SBkZBgCX04uHAQEJKkIkJIT2trZswsykl/QL3m+RnSKpayFJIS+yfJ+qwyi43Jt
	 BsKnV1fX8sPelvp5cQtj0S+pThQ8btWmVrsRGICwiAi40YYiRpUN+hmfnmHcOK/EGMyA5
	 C3eK4onyANpFlwwf3Q9/46TGh8k3a8McdKEoCoewLjTZzZqP0BnIFOH9jvDrBsTi//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cd4lVA35;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F97606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 17:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=cd4lVA35
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598afac7ebso158838166b.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 09:08:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797959320; x=1798564120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oLBF5dZkvmqdolplLOKhzdy5PqsWk6qUxHQX6DmO4Y4=;
        b=cd4lVA35UwHgQP60q4iMNd0eMPcUyOnpf21AiryS7XksfSy4Z9lSv7z30cb+VPWQQ7
         l/SvkEV65SPOp00WYnq24kNsTT+GoosNvQWDlrUFJ3JbRBMNzcZEeLcopC/y7QjuhcRQ
         waEQN6fHZIvrlnvP5d2vaPv8xd9ihpzPs05C0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959320; x=1798564120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oLBF5dZkvmqdolplLOKhzdy5PqsWk6qUxHQX6DmO4Y4=;
        b=x80SRjfq1TSxwHQ0zumw/G+f7YSt0aEwKJymN3NCtk/OxMXD8o1ooYYs4PqkAISMdA
         bO7aQ405Dlz+our5QtCp4/9G3UhrRx76JW256vOUY2cgOH5TnE+80vD52a5kjWrKhC/p
         LcVH+y1cl04rmY2FmqU15APrTGfQZXayMK7umdzCtL8pXXtKQ97OyvP5RJSo5K1YAggG
         hB6wqmaqXQJfFXcyjQhY6vS9A+Ez66zkaclJgF3OAv91eosKWqnRKiUgN69E7VADy+uV
         wJSAOAJPfcyKnZjynUCiIJJrsylwXACFfQTTcS+rcspUsYDcUF6LMyDbfWItqGvBKhPC
         NcVA==
X-Gm-Message-State: AB4q+uF+Cu21Et5nGBrnAwC0YKgPa8z1aQj6Pia4OiD4jo7/9Nmjm5o0
	tPd3wZVBSeqahSq8RsLgV0PJC+oZL8yc16+r0Qch/n8GaGkz7BuL+fDA2ODRbAJUmmWZk7B6ee/
	D5bjBs/g=
X-Gm-Gg: AZFdTZenhQtSwroirYuQ5oGgIFedBBd0qfl2ZTgQwtookjYxlVQmY/It5Zj6yWOzxf2
	SMkyEPL0zy285R1xdEifYJZT1p6q17qkS3HvxUBaKC6YxEuM3eiLORN8af2OkDsguTPcDAR27Q2
	CBbHYDZZDUwrKWdI6j3Enp+jqPCF1nhbVVkZ3q1vjsoU6EiXqphrZgumqnDEoFFgxK9oA5Ts1Dz
	yLa6itWO6MI3saVwXwTTsQu2XHtGO3rANgX8FodyNWYbOipMHKKp5vO+FS47ykzYDYjn0sGS5B/
	JvP2nyvLz6+fo66Z2TFuX2YynYDmDrwXpUf1GC1dl4gUEMZhMzUmi+14xEEf/I895Lw/T7Gltrx
	ANUPpdIOcbYg8Fem/ZidKJTjl7W42M0UGHX+PrzjDhzXZqo8RSE2zcDo6R1UZVGvYvV+cnrMF1d
	O0J1Vjgj8J21OZjMy2RUzCCr+9HkW0x9o8kaASLVjU4dDxKixskXQKcRCREK+Zmlj8yo2QOj8gQ
	6OhqSt7tsSOQNuBvVAP7Qjvjp/DjruQHETY3+N/hNHv4GgBmX/VLFeJFTnJw1zW9mc0Lfnwt3Nh
	Gyxcc3QIjWMN6n5MyB5Yp4iOc94eqp3fZ6YGUdK4edAqnjLkZTKrq+MTEOC8h4zhIU/aGoULhJg
	3KheAgj7Q/CYhOFvFHYVcWNaX
X-Received: by 2002:a17:907:3e02:b0:c42:5363:38dc with SMTP id a640c23a62f3a-c59ea8111b4mr184721166b.25.1797959319984;
        Tue, 22 Dec 2026 09:08:39 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm271040366b.7.2026.12.22.09.08.39
        for <linux-fsdevel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:08:39 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1007993a12.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 09:08:39 -0800 (PST)
X-Received: by 2002:a05:6402:3710:b0:6c9:202:c124 with SMTP id
 4fb4d7f45d1cf-6d30083ae6cmr1731918a12.35.1797959318971; Tue, 22 Dec 2026
 09:08:38 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-work-dentry-atomic-v1-0-77c8f9faa3e1@kernel.org>
 <CAHk-=wh-bfDr-YjE2H1tjEe1y1Z5y5hzL9taowt9N6sxi28oqA@mail.gmail.com>
 <20261222-uferbereich-unfug-teilgebiet-3b0a6492863d@brauner>
 <CAHk-=wiEOuTBQX4M4jYmsjbGV11bzbiwyAMK6oDTksWMqPmDMQ@mail.gmail.com>
 <20261222-branche-moment-murmeltier-325c4c1b084c@brauner> <20261222-damen-elend-holst-8ce5777f632a@brauner>
In-Reply-To: <20261222-damen-elend-holst-8ce5777f632a@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 09:08:22 -0800
X-Gmail-Original-Message-ID: <CAHk-=wizSXisNxHu2qGRdjRPpCDM6kvUG2sxBWpbTXZkZLvJ0w@mail.gmail.com>
X-Gm-Features: Aa3M54r87xGVEzladPAskl38b07x2it_cnW29SLLDPbhp_qPPX-ZV2Agh0VDauY
Message-ID: <CAHk-=wizSXisNxHu2qGRdjRPpCDM6kvUG2sxBWpbTXZkZLvJ0w@mail.gmail.com>
Subject: Re: [PATCH RFC 00/30] dcache: scale the reference count
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Neil Brown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 08:39, Christian Brauner <brauner@kernel.org> wrote:
>
> So I know you hate patch bombs so here's a tree:
>
> https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/log/?h=work.dentry.atomic

Yeah, that is easier on me. But I'm in my merge hell right now and am
trying to get through the bulk of things before family xmas really
starts for us here, so I'm giving it a quick once-over.

The naming looks fine.

But I think d_set_need_lock_if_idle() is odd.

Isn't that literally just a bad way to write

        return atomic_long_cmpxchg(&count, 0, D_COUNT_NEED_LOCK);

or did I miss something?

Anyway, I only gave this the most rudimentary quick look, but what I
saw I liked.

              Linus
