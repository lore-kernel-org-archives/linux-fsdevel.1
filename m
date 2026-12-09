Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796774647;
	b=m2zLMoJ2o6xNbROkoajLL5cis93HdYViS8TC/LbS+E93Ng5QpJtFGc9NwfTZMP2/8ssB
	 t9f3eQOZ3dXKyjHAelQfCNx4vu9/kVdOq/zJIiV+1EEoTaWE2TB4x6TmMxzyhkGYNtYN6
	 4NgNKw9zQNbOU4yst1THSINiTMSOo77ilun3b6iEnYJIQxEcriWkX+JfPpqNxDsWp0Bsm
	 656Sv+cs/9AZeBcpPeU3s8CIgIVb3RjEuJoV3PzSTmd9T8uVdPYdzabigb/OPz2tgtVsx
	 +G94F/55FfAXwQfqxDr91+dC9FxDmxTc4Iktp/mZADXw7soPuN+1CuzLfmoCWm2UHDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
	b=HyFlJGNkM/0AvEj7SHqhyqW2WNii+PwJzH7CLhaVVmVy1ONwxlCleg9XpgN0fmI1QoJI
	 Bdl01i+0gQ5aGk79DkqGylUOE/xJxuXliterCnurusw7J5R4J+KVMyrjfhyt8RJR7oRed
	 3BleIuwr3H/pCM2M0bC6LM1Yqv6Wo7Yt8Wz+m/okJ4C4PMczDprmzoi1lw0bobVb6+jyp
	 w3gR4DHyRES0KChA3Dcb6EhpOSEEPYk7UwBVm25ooLDlorj4xeZstwEyROZjxy9tEeU3H
	 UYz6MCEYyDOFRGFfuwQUNmG10IlkOspOVXzD1AYm/PkA0ObnZeGVNr038XWyUpCMGUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4;
	arc=fail smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9FC606A32F
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 00:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9FC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so263113a91.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 16:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774646; cv=none;
        d=google.com; s=arc-20260327;
        b=LGuGgMh0N8PeQCTZJxuWOOcETXljDSfbxL18Sj3fKM2iAtZ/XuY7pRDwVhRnk00Gyi
         1f2tAbm/YrWFLQdTkTRsTa3064KGpUKhCkHOBPAwD0pc01n7ToVgGES2KhUz10pqVzG5
         +meCZL6XJJHhe+sH0ScXdvbanIa8j3RirPdhzGsZMiTituSWyhjp4E0X9uch55Ze8tpB
         m7Pd3bEiow41UiZNS638s0d+zLzceYWBAos16tyemphC8qfrAymLszxUcknqrIR2iAyX
         sMCrXuYW08S6IugKEM/W/VIxBQtRHeipYJx8VSY/ouY/JbOX/kPujnGnQutyXGwtHW4S
         +aOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        fh=rj45SHNKeCpAUH1sKKKoF1XdwKAuxoll3cUtH2vankg=;
        b=lNfM+gJ5Ixo7dlz/4HC4difNmdyitfPH3EfB8yQ3amSc1bCTMNc9Sf/dNSdx+frrPp
         aaECqhLRFlfoA4Gw2jAE4rAgX9b2nZJ/vyu61ARkY7Y2Rck5m09j+v5TOgLTaHY1EWB5
         hMEnE5cM35qDAOzzddubHJpLk/KSgJsrMeU8fGX0IT+WRfjufg/KZ6v2iSD+pLNCUSHN
         +hRi6/9Ug085qMUVMgoBeMsyemFDG9qxRNnHesQHfTqB1sPNNRoQelsudxsHqHYIlnFL
         O1qF8cqkPlAbB9epmOsNfc7Swima/VI2OCQYio7zol7Rcu9jhXOAql5cAJ/B/6PAoy6x
         bclg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796774646; x=1797379446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=L+PVR4w4ZsRUxy2Ph5xaanzy8XlVNwxBTtAWlpXuwpZc9eHkjQnKMwH+/TjaNkK8ZE
         4rvnCcOtIb1LSb3LrqXJDLejOj7JzDMcyiChA7WcKXe2sbOCnnIJTkO0O0UsT0sTTg8q
         O0zOEp5OxjAcTLfB5yXIHsApBBkMkIGfOEsLw7of0lBsRH/+GxFVHFjf/Ab8cCaMoTqr
         0T5pwbe4fXQXY9j7ApQ0ps69sn9EdkXW1XJOZ6ENVwdraOltwzTWu619nRjPolhhOeny
         UFUbz/fZ22qS1WzL75BfsMgLclbn8qdEUrl8/3zutlWrO7rFQ8c95H43sti6XaAuwfh1
         NgAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774646; x=1797379446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=n80yfxPAgQTmpn/JQkjJvNvD1H4nTYniu3ipML81xwmjbeKiutaa/0XVm0sSMw5x2R
         aN+ub+UA7HmTFisx/Dz3HhD1heiSyAvpzYh0Vt/43QXrk4h+/uy+vaxc7bhntnPaBo2c
         laTIzAWiJlJea/aD7htxL8Qkf1LlPvegirNKx54iWnVi+11v7SYNAxwzw6euEK0uSE2T
         4E4UMQDkPc6OihQXLZX+EyEp87zls/A4wO59IqN9mlBx9ruiuY2eIa4xdd4ar+wDEDFX
         DcD9fo0FbWtiw6FdyM1MTodwlECTQDuIP5M2v1ecqSoxmKZVH0/D1Uxn/0B3z7CHuih8
         50fg==
X-Forwarded-Encrypted: i=1; AL+hErEnvboV9ZREh/q/TwHwhhcueuWNrN5XRgPtVOJqoc3Y0xU09emyRh3ZFW9gCN2D/OfqINwn+7jBXp1mgU/k@vger.kernel.org
X-Gm-Message-State: AB4q+uEPwle4mJbbvMvUzOiyv2Yg996oP69dfeEywsNWIZM56cveKVQ0
	zP1Zj7BpZe4YZiXc10EyjFHvIMHE2zbiu3nG9pp8hkwtYUuEgv3WQ2cugNZzilVabmPz8J/lQ8l
	csNdWz6so7yfP/xzwCINFw35ZJQVaVU3LIKz2tpoc
X-Gm-Gg: AZFdTZfLXoQQ7bRE19t0FUgdw5vgiZCl3BwLo8g5eJ+0LG+iRufKTvkQnojyTdNSRCr
	t5KCw2DD0khY72RR3ZvRBUg2PfvxdhDpLFlbTWwCplUwUry6uROML8ZTxwIsCPzMl9joZiHFct4
	wZab7FbP+9232RVbaJQ308qQCWEtmVJG+GHTVFRZDN4BjU3QXAEY6KQu9dK8zgTcB+GrpgZqE1N
	r8Vt/Hc/317F/62gvtQ53e/ZIWe4jRd40H0UxT++nTJZJWgx2pG3Vbn4HTcJCs0PBC+uvrd+Hhi
	atlbCZBHLMNs7QHmi/3rnNBa3C5c18Z72anwrcjwF2sz55hExuO4ZNsiIfLIuRIRymhoE2cnp1C
	2HbPKNr3rZyfyeUuhn3nXbg9dWRTxhkkNDH0bYInwEcSlXh5nO9SvqkU/VuOuCJy+xnaccCJRRa
	swrslME+SaC8kWSg==
X-Received: by 2002:a17:90b:6cf:b0:3ab:be66:ddbe with SMTP id
 98e67ed59e1d1-3b86f5050d7mr1251418a91.28.1796774646093; Tue, 08 Dec 2026
 16:04:06 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <481c20b898f003247763475ef417c321@paul-moore.com> <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 19:03:54 -0500
X-Gm-Features: Aa3M54oyTigGPqYqGkAvZQs9w7bWETqnj7zAD24luJSJ8XQOgjpzimzKh-7eP7M
Message-ID: <CAHC9VhQJKMfiy6FnFqqviHGcukAguqTW7aytJYk_nuesHZpTYQ@mail.gmail.com>
Subject: Re: [PATCH v2] lsm: don't call d_path() when current->fs is NULL
To: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: jmorris@namei.org, serge@hallyn.com, linux-security-module@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 5:08=E2=80=AFAM Drif Abdelmalek Mohamed Said
<drifabdelmalekmohamedsaid@gmail.com> wrote:
>
> Hello Paul,
> Thanks for the reply,
>
> >  static void audit_log_lsm_path(ab, inode, path)
> >  {
> >    if (current->fs)
> >      audit_log_d_path(...);
> >    else if (inode)
> >      audit_log_lsm_inode(ab, inode)
> >    else
> >      audit_log_format(ab, " path=3D?");
> >  }
>
> I got your intention in your v1's reply, but i think that changes the cur=
rent behaviour,
> if current->fs is not NULL, then this would only log path, without inode,=
 whereas current
> code for example here:
>
> case LSM_AUDIT_DATA_PATH: {
>         struct inode *inode;
>
>         audit_log_d_path(ab, " path=3D", &a->u.path);
>
>         inode =3D d_backing_inode(a->u.path.dentry);
>         if (inode) {
>                 audit_log_format(ab, " dev=3D");
>                 audit_log_untrustedstring(ab, inode->i_sb->s_id);
>                 audit_log_format(ab, " ino=3D%llu", inode->i_ino);
>         }
>         break;
> }
>
> if path is logged, and most probably also inode, and your suggested chang=
e only logs one of them,
> Is that intentional, or am i not getting something right?

Nope, you got it right, I got it wrong, my apologies for the noise :)

I just merged your v2 patch into lsm/stable-7.4 and I'll send that up
to Linus after it has had some time in linux-next.  Thanks!

--=20
paul-moore.com
