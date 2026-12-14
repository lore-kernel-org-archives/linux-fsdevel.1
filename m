Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278756;
	b=PxQMdTYMOl8H6cf7npOuI+V3R2rN8kABi/jofqCCJaZUFegqCJwBHrxeVzG2UixCjMvl
	 b0Xt2CvW+ZeTcNrxU41wGEY+CioXulKY9fTEv/eey8v1y82HOfk/bZ1IYzbEIrRFvm5RK
	 uh46blg1S9XB+CX7CL5u4zEhIBkMTRuVz0NkkklEqrUmOTMOgL7YcxubHZTJIp3m2C3z9
	 WmCQ2Ia+05hqbUoKU2BM8oBZceqelVttRyIAOr3WdOjPShxlic5aKhfEeneXGLhX+A0TC
	 6/Lhck0Gu3kOrDbxZY51rayL/X/a7dsBCnzRMtRCjbNYMLCh4x/EU5MJCygbYLN+43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278756;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nLwvEdnlPZylQl60KDalx79DigXEeYva6l2F0FDuZcg=;
	b=sIyAYMjq12w0vftdXer7tOCwctCtYTCXqXTG2INnkJBTXwYv6gMrCBHYiXqAfRbWiT5n
	 veEklgyRiMNf89OKYK8VdeEgOGSzHA4Z2/k796SzN/8xDTry2mdCxqYTNW1UUuXuRpzWf
	 N3XZQHhjG0M5yF4xmC7xi1GoPDw5IE3S+CqTOGllmXvnaSOMK69qTKnqHIGdI2rjTlcen
	 kbSMHLHdCRADrnUDwEom6ZvkcGLAUNxcQhHqqkIBhi3ksv3hlxlX3S4wOg3rupzhrG0Mk
	 I+2PUPLyZ0TrMPxzvg97+S4aF0RfayAvq6xjC+za+GZSa8xjDsEGg7Uxh+6aWrChdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuIAROwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765CC606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 20:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IuIAROwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384361F01568;
	Mon, 14 Dec 2026 20:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278756;
	bh=nLwvEdnlPZylQl60KDalx79DigXEeYva6l2F0FDuZcg=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=IuIAROwFh0YS64XsMMj6V+0b0C/LUdrSAsPy1Boxwz+LMftdoiHWqkMi0bWnzIRCB
	 FjcgyUcqlldvPDyhwfR/MQMHT73c+ZdYrPRjmFLf7i5vQNC61W7TLdH7XmAWIc9IZo
	 HvxUV72x1ri78yzopn/sJhWvyOQyhKfjP0dMaWllpq4eqxkbh0MdfTw39b3zIXTycf
	 tgZkkp0wxK9Z2ZKhJr21u4P5FmigINIsX3d8oGwqDQiCUb8nL5/03UmnfSl9VrJbKU
	 /9DoNga+l93SwAeCzcFdxI/0Mb7Twu2Z3rK0fu6Z+aLdAqbpoNAVTewfgsnMwgSuuV
	 iEON4fw8I+2rA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id A1C3B780043;
	Mon, 14 Dec 2026 15:05:55 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 15:05:55 -0500
X-ME-Sender: <xms:I0wgawtd-2ol_7ozaJxMsKPs5hhPp9HbUN_Fd9Sc6FRaHvmqvpcLrA>
    <xme:I0wga4RTUY7mjm5TInhmoPWpn8ZSStHgOsEUFx7oXoyfmKkG-UUwzl_tJ6-kxwXhM
    q3-Un3O-IYtkgo38S2gybOD-l9oR8N9Meo67rlWGUt29NH1W_uiyt6g>
X-ME-Proxy-Cause: dmFkZTEKeMfA4Bdq7/57lUNtoe6A5xwxfqoVRafp76YYZxT9bN/z4iORuQy3AIDnbbU+ON
    r6UKeGycUMmSMrwf1CQMDo0OTjcgdufKDuMDA0kIcUE6qj6cJTAQH/M1KBMb46eDjXI2sm
    TIUT2EQ0yYXWR3AvL+e8qLjZImPncS0AQ2QSQNmq0NU7pcovVDOS8o7NNquzr3uXfI4FnN
    JpICi1luR8kjVJP/scVFlx0I7QFp7RhQ39IMEppBaiBS4iRT2rjA3zjjfHzo3GmlK2wUhh
    9+eHHT88PASrOVCyMlO2j/QsbbpSwkZ9aLoZHrp7t7yzEeQW2+xA2pzDYqgkpD/GQ8jIJk
    FeKhDsdlV6cFwFV96qaBAt8Xz+Wtokc+gVzjvoXNwRDwfNQVw2J8xTF/xSFUWNet8iJbRC
    MtyVkzk81GGLFIm3h6EtJUDHJcypD62KynBHo8t9Niie4WUfagZOHgouZg2ZMkRCVhiRWU
    LLfTZ5M7BTsGNm51o3+74vSlJ7E/GxnJGzr8BWZ29iMJItB2WgtQh8ATPkJpQPUaeRggA3
    +svU0WJuIOP0w5yIne7GXQyeiDG0cEgyvERYefumcCbETPHDZnj811plrMSbIDMsChlGGl
    WprX+X1N0ZDocbrfA52oyPYFKkDsOJBeJofXWReJmN5mIi9wHZCyD3P0K47Q
X-ME-Proxy: <xmx:I0wga_HeI2IEz0e_h0D7V9BZb1v1bM_UnAUI-Oc8rJLevlDtBhljHw>
    <xmx:I0wga0dEvbJvJyztORGzZ72ZKwG91KAndDr67QIakLcT628r3REImQ>
    <xmx:I0wgawrq-nL5XiVgiX70JlMnRC0lfA2oTDuYiv4znGlT8fDkSbET0Q>
    <xmx:I0wga9AgvSImWq5TYSuCvDArnwBgOnJBwizP4voYV9ZqKro-_k_-Cg>
    <xmx:I0wgaxf6sdKcFS7qrCpl_VmHdxo5xR4XD2c2BKyoXG7L4eojE9T5LRkJ>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 71819F6008B; Mon, 14 Dec 2026 15:05:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AnGefZkeHgAJ
Date: Mon, 14 Dec 2026 15:05:35 -0500
From: "Chris Mason" <mason@kernel.org>
To: "John Hubbard" <jhubbard@nvidia.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797277056.1.20537.0@kernel.org>
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> In other words, something like this seems like the right thing to do:
>
> diff --git a/mm/gup.c b/mm/gup.c
> index 7d43ce717b24..4dab311c9607 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }
> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }

Thanks John, if you want to go this way:

Reviewed-by: Chris Mason <mason@kernel.org>

-chris
