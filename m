Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828958;
	b=wozLEy7D96uDm/Y+qR1+OvfI1cbfXzpuX6GsFngyhh9QkvUqInpJErKw4pdIlStTzXcI
	 GoQIkla6LQHssSMPxc34Z5FN9pp/UG4pfJNewkqSwleqF/PogwEMW3mTQh9UnPJyU/CwH
	 xppjq4+/JzIfUaFeC3SzhdkPYRzFjbBpkcVo2SCr9sK4n2v4HGDejkkrqZnS2z69ise4Y
	 spodrhhlHWrdHnjRxa7rfQDBTb5Yj4ZUKGI4wf07kbSglAaX7S0ZQgiDpHTuWRuDdxD4Q
	 SmYO4FW/MzdBDogdb6HwTf4BvODdKr96T3uUy3+ET1K9UzkQumpZaS8GKK1+bLBYTFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
	b=02i+fFuP9VsdLx4/n2ILBa310kfY87QifY2oPx+KkUrHujWi5ToGXVA4rKHG2aI5cJt1
	 qn7X40bsg5Xd0m90k2frTrR7ZmiejJ5hB/4wZXJZ3UZcyFOA/JdyoJ6ksfH1JN9yaEK4Q
	 bF8S5l0q06cAYoem2E9OsaT0eJj3ANdtPIa1vmlX8wgINfAX6a6ycCiSUzml0Eol0eiLB
	 WHVetQ3x9+SmJ7ogtoJ/C8dC4XCBnpKeyrcu8t/YRE3oWNB5Bqg/vLIPJCqVulrX3/thf
	 GnGor/cxSQHpEswXUc1lo6f0hc69bcNbG9NNuvWilri9IZvge7ZzZshNcGjM+X4pJqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boyQwTqX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E569C606A698
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E569C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boyQwTqX
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so7743151fa.3
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796828956; cv=none;
        d=google.com; s=arc-20260327;
        b=BaXNAB2lJZQTe1vZFzqIhG7J7aqcYEXbLeFXi+f8Ed2FT55n2mi9Wh3R7pik8FejOf
         zBJfrPQMjVyrr6nR+P/wYjbsHVjISLeO50+vqfwSmxDarU6N9s7hpdGW6BQZIGYDd/iY
         4RhOluWStFDBbLxIYbXnBfs8dSUoSLuRFWX0gFbSwFMaTF34NoddHfJjCJdtr/kNhKy7
         YOFdnFKPPmv1aZ2wFDPlPWivHUOIjsVV/agf/znmTZCZSrkSkG1gD6MP8vu6GKDXY/Vd
         wieEZAkYuWl2piZX+9YBGCBky7/NHUCER7llJAIe+QTjRjh5XaMrBCN/Nbq1PT3hbeIi
         EJ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        fh=ZUJQK6uzQ+/Si4aUaTEG2Ev3id87zSPENVU2WRXwBw0=;
        b=J0NJsOo0AQjIB86VKp1pabQaHMk5P6UAVAUeXroP7Q+W2FZwNoZicz1Nrr9330U4FV
         qzjQWwqxZ+cDERKmxiIZWi1w1FV5ujaNiQQugbzrjh2oXDSw2ZlD1qy6ZQ836uQGxLPd
         gLHlahwLj6F2zOKPu2ToTvuTWn1ckU+JK/3W5GHm04V6hILhYRpnHaxXgKHXxp6K9icb
         ySr/Bx+jJHg554zGRiC7L2bMG6sMCLMEHAxBgWDqBytM/hFb4KmFoKdXQaR+MJtl8ufs
         HfMXXk+fkFEHo485T/ch6953EH+nGY14fgJ72/zTy0UT4AbtemM+AhLaBJwV0x3dbxMN
         kuog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828956; x=1797433756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        b=boyQwTqXLMgY7JY0XWqZmFuPcUWB6YTdtvcliCX+TrgXgPJvq48mBFjka5WNFaE6b0
         TneFmp/2fP4DyqCP/rtYn4UiLmTR6nylPvUiLEAinUk6kTl/ckuP7FbC/cdXEonEGh5M
         fIcvHmaAk/hpcCeHkiWEXnK3jx2C8+YPJSF3b29bZ479aESVgAE0CKnsA9kxe1uqMmeo
         k5WUr+mSp9JRt60HzAH53vfL0zikZ33AKBWCYE4nIfFbTkX3fn9rzCHMpRWlVEvxF11u
         ChBLAg1jM6WH1UR0zl/ZEZsq2W6OOeAVrVYV14PLOjxKAXsl6726K6xVFdQsH6Ig+M34
         M1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828956; x=1797433756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        b=nOF9WTdN1CgB0Eltba953zOk8Ou3aP425i8W3J80oqL0z8XOMqjg+Zrii/BVMab3kb
         vfHa8Nlr9UdtwqRiO2dPI0shOvoF5qM0jLYiCJ9g8p8j1kU9iRCr8nUbNNlR/OoFlPXv
         YAd+hWjUo6YB/OPmoVBror0cqHhoPeRfO8u3s46zj8NS3IVE4DFq0gzkGbsl0d+LHWAV
         IX8i5yhJxbNU7DUgRcvYe/nFDlbVSi+aKp8luhR5M29q0QcnjL0eomLHZOQxb5wnl05g
         kzHAyGqvFCTU9BoxOnQHr9f90bW0aaKjM2eNe5Ya97orpIEta9ZGwnjXBab+LJk7/Xvt
         AxFg==
X-Gm-Message-State: AB4q+uGETM6Du/JmW7t87L2A0Q0s8egJGOY6QnwL80q7eJEllUVANn+t
	Iuvvu175DKFppDZjsqrcdwMMMlgGyd+QGU0qghwb+aBfGNFf/kZv73VSyQaj4q/aqMu1drKkSRx
	ZzFkn2F9F0t9TtmOKrmJBGUX31KMTORzPyW6ermW+TsXt8ZtQVkqBvuBV
X-Gm-Gg: AZFdTZfP8dpc99s8NqX0ZfQv249ef8+jRBeMg7mriO8PXs86Wz+8j4xcwA97eDPJym+
	H8dBMwhg1vpxXo3V9lWTrQp39V2BWXGjaU8zxAYt+X0fbpW1kx4p4Y1c9pYT8MxHGOBzAlbWsi5
	e/e01e6whKhqjuPW0S1TTXpUl/A3Rt4zvLerjcBDSZZxNOE5uYF2Ji4ezAD7z6wx3VJZ1Blohjk
	YGXZknawt7nGZNZfXggiI115oljXxoYUuCr/MvajYkgKzKGngj+0vKSTSwpbiN+nQitj7CN9aH3
	H3Jg+qVWf/TqZCF8ZO6uONQqd0Jse3Q/HZcMwOBXBWhb2yltrGHrP9i7ZX8/0cDdvcRCorRqK+N
	Ha6Vvho8mdc/diiRlf044YVZmV+YDJDHNcGeqfZhuFPwQN0HrSW6Y0HqENWDtxtKHfgpTGJ7M3q
	MDBC6UYjilN8XAPb4+F5f69ee6PiWWP486JE7jIbgk9MlOgphH4STZ8hQVHAMXGHo/vZ4=
X-Received: by 2002:a05:6512:12d1:b0:5c3:8fd0:4b09 with SMTP id
 2adb3069b0e04-5c3b4b31ca3mr903084e87.17.1796828955627; Wed, 09 Dec 2026
 07:09:15 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124033740.833270-1-nilayvaish@google.com> <74B03DB4-CE55-410E-8E18-E6B8A02FFC26@linux.dev>
In-Reply-To: <74B03DB4-CE55-410E-8E18-E6B8A02FFC26@linux.dev>
From: Nilay Vaish <nilayvaish@google.com>
Date: Wed, 9 Dec 2026 07:08:39 -0800
X-Gm-Features: Aa3M54qh9lBBcXzUxkYgkrG40tn6np09trao4Ht3PGvKtjBZ5CBjy4DaMPf9AqY
Message-ID: <CAJm2bjoucNhUhCG+PYWmkkORcQ_x6RaYBQbQxCrRt83z_6z3yQ@mail.gmail.com>
Subject: Re: [PATCH] watch_queue: use page_private() accessors
To: brauner@kernel.org, dhowells@redhat.com
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bradley Morgan <bradley.morgan@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Pinging @brauner and @dhowells.


On Mon, Nov 23, 2026 at 11:45=E2=80=AFPM Bradley Morgan
<bradley.morgan@linux.dev> wrote:
>
> On 24 November 2026 03:37:40 GMT, Nilay Vaish <nilayvaish@google.com>
> wrote:
> >watch_queue records the number of the first note of each buffer page in
> >page->private, reading and writing the field directly.
> >
> >struct page is being shrunk as part of the memdesc work, and its private
> >field is one of those that will move. Direct users have to go through
> >the accessors before that can happen.
> >
> >Use page_private() and set_page_private() instead, like the rest of the
> >kernel, so that the code no longer depends on where struct page keeps
> >the field.
> >
> >No functional change.
>
> Cool!
>
> I like this, makes sense.
>
>
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>
>
> >
> >Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> >---
> >
> >Notes:
> >    This patch was written with the help of an AI coding assistant (Gemi=
ni).
> >
> >    Based on next-20261123.
> >
> > kernel/watch_queue.c | 4 ++--
> > 1 file changed, 2 insertions(+), 2 deletions(-)
> >
> >diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
> >index e2bdd5fb0db1..eeb7fb9bc0fd 100644
> >--- a/kernel/watch_queue.c
> >+++ b/kernel/watch_queue.c
> >@@ -71,7 +71,7 @@ static void watch_queue_pipe_buf_release(struct pipe_i=
node_info *pipe,
> >       bit /=3D WATCH_QUEUE_NOTE_SIZE;
> >
> >       page =3D buf->page;
> >-      bit +=3D page->private;
> >+      bit +=3D page_private(page);
> >
> >       set_bit(bit, wqueue->notes_bitmap);
> >       generic_pipe_buf_release(pipe, buf);
> >@@ -284,7 +284,7 @@ long watch_queue_set_size(struct pipe_inode_info *pi=
pe, unsigned int nr_notes)
> >               pages[i] =3D alloc_page(GFP_KERNEL);
> >               if (!pages[i])
> >                       goto error_p;
> >-              pages[i]->private =3D i * WATCH_QUEUE_NOTES_PER_PAGE;
> >+              set_page_private(pages[i], i * WATCH_QUEUE_NOTES_PER_PAGE=
);
> >       }
> >
> >       bitmap =3D bitmap_alloc(nr_notes, GFP_KERNEL);
> >
> >base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> >prerequisite-patch-id: d52d42a2ec9ddc2b12b3412ec0d07254b417e60f
> >prerequisite-patch-id: d8338f943ba7ae297eefbb26dabc3bcfe7994461
> >prerequisite-patch-id: 3d99b53c242296b89d7f7b41f1995188f5a02369
> >
>
> --- Thanks!
