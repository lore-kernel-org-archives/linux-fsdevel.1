Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437632;
	b=iO6NwBGWjfjac3THxrWIc8KC6rGU3oCN8++qLhhUlYF90S0FjsnLAk39ZqKbIaeIhOLj
	 sHPxGR6s7FHFRgM/+AbJ5sknzRV3dcqsOclQyntw/5TTK3M+NC87vRVU6nlk/eNNtDv/g
	 9XwcWZD7hU8LLoOJyACfLegXE/jDUkoHo29X7Sq+rx6kmAy287q21973fGOPrLAX9fKPX
	 u6ms5xG3OgC/geT76vYZ8kzQSYJ0zHhSWC+muN01MnZVopvbJWmTwMRkUgB4M4kT7o/Ob
	 Nt6wwv3EKFNP3K+ft8MJqWbAIe72ZR67mFmUjmIckNRtdej30SEzBnyNEKc8AWZiSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
	b=WjxVzhrLvUzNk0lRic05vfCwl5b1RzSpPdpHs772kQkwn9L31zGCujgVXdl7d05AA9tM
	 0HwMP/O5Z4QOV1HJnTMYnZ1J7iqhKTeXHGrdl13wLtG3K4uZXYk/hXWOL6UDcSNLQgFNa
	 jaP7TFZvBU9Nrl3kVxTlkyDAcWMGeqZ7H+4EdhzBZsmldZdD3M8PIoPPvspsDNLbDBQmG
	 eobSBTKuBZ07qsr7X0cQKXSqVIsq/CfTEBgl+m0VShPPgWPcTAj4EIOVxoWfJH8lMmlgF
	 SkNJj7Jq34pqQLk48wfUmbt4RcWsP0gXORi35UsHut5vP7V4tcE/Df3hTNiG5a2P+7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bj2h74r/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89E2606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 06:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bj2h74r/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so7796728eec.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 22:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437631; x=1799042431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
        b=Bj2h74r/JukXGwlWE5B4ODEBY97bZw8vTnaEfPItTThIQmyk8JReL+p873IsSKtAi3
         4EBnl1+DeRWYfLa/jZYhYLCH3JOB8gC2md0fiLFuS/FWsO5D13o4J/rhs6wKMMwO9Uxj
         v/0elKs43UAmBlgdwrVX4UK3/v0hE5sIHpKwA8YlQbosjxCID4hbH6Nbt8pEAs5tM8T6
         /vQ+40V5/MlpdJGUsDsEFtfXEcqTLP97YcVgzBRAeakHuU9LAbC66nGgAk91eOqr7Coq
         AIrtH47tR07lRv9d4NS2T5mutl+uPxqPXtRUBCWcoR+Ab1t75V9povrutOSJDn3Atb6S
         SIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437631; x=1799042431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7dx3dUtZ1mNpwN8LPI+seaS7D2Bp6Rjpun9fT4Ck74M=;
        b=GVxTtcI/96qOUHDmpG47eM5gB5IiZO2X0PsDH21JACQL4fsVVZ3HVJxjcvQfLbhNl/
         GBAy77VS6xaSWk7aIYQtFfIAAVKXydpCaWhi0o152fARJIon+b2XIdJ/+oY/Oq6Frrgu
         oFBQ8/4qr4mC2/BEsjQGZXht/VFGiaPTE9UmZ4OzwMtLTZ8v8TnjfrRbKZDEzrvYGjQO
         ucwWrEBHRk/rFFdlrCBv7XVGd7qtnGQ2bPDuSOfrpZJFbqkqS034kdiyRMmmVAO6N4Cz
         wXSsySPiF2iVMXYnOzL+DYqCvLqSUkQgAsrVpR4C0BhhPN7QOWJPiz9pksJT1F/+GujW
         YTNg==
X-Gm-Message-State: AB4q+uE600Tg4roXSMLVmlIITcIXw4GXbTcC5wgkBOvKm5QFaIdE71Sv
	GN/rpvVjT+EILOpt2BszqtSGmwj8lw0IRfE8bVySBmDHjaNKNRUJkd8=
X-Gm-Gg: AZFdTZd0mJweGXGthcCnVnuIrrB759Y9IIGrU86s8EGNUPeXi2mV9+Kl8WOje8l1TQG
	ZgI1IYcJrcQMZgc3Ro5atHgZYHx/TB7Iu7o7i6ns8dZ1ksHngBelfIJuGX8kait/OALhQLg12rS
	ZajBfO4y9kFZKyEJMLcHKzfXnGAItAioix7AU0Oobqj7jnIRRoKPsUaZqyOsS5OjcSzrk9dOkAg
	klfcDDvb+yFYe5LliLZHLgAzoLZt/VSHIUXlS+9wxi5a07v9ZvNJ/MavN2zoKre/YIjl/F1kQUd
	jsV1Td+1wngSgHE3qWXOqt8MvUN6VuHv2g+1FaJPj3XoXOmr+AIPdryTmcgSK3tpoR0GHPQJ+n5
	5xaKaDp2E/wGkTsdReadDtd3yBO9OeYxLrwyV6ZW59cHcvQQLxz3B+NaRnI0mQsvDM/Vyn8aUG3
	GO9PzWIUZ7n6ystD1iTqGcJ6AEAPeNWIt5F3162BIC+gc3VuI0oEtFhh4RLc5gcCIWAeI/IxA8I
	O229+5dPZN720jwi3PBxRqaiTzE7TEpA0o0PL5T5C1f4pNEEmZwPSXPsgXaZJRLmcBKTmg4JJ/S
	9juR6pSHMy9OVMq7/VJhN/WQVfhcaOnletMBrF9AA5n2B7g6ukx4YoRH1sSbU8sJ0LazSWCetHj
	FVYOywvfm/tm7
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr27770254eec.10.1798437630844;
        Sun, 27 Dec 2026 22:00:30 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm69904903c88.4.2026.12.27.22.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:00:30 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: willy@infradead.org,
	akpm@linux-foundation.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Date: Mon, 28 Dec 2026 15:00:24 +0900
Message-ID: <20261228060024.1838944-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212150802.177832-1-malhyuk97@gmail.com>
References: <20261212150802.177832-1-malhyuk97@gmail.com>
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

Hi Matthew, Andrew,

Gentle ping on this one. xas_delete_node() is unchanged in mainline as
of a79543c10b20, it still calls xa_node_free() before clearing xa_head
or the parent slot.

If you would like something changed, or want me to resend it after the
merge window, please let me know.

Thanks,
JongHyuk
