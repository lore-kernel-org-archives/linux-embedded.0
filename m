Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796254975;
	b=mktFsWig1rWa0Hx4WWxwlKxcwtGClXAsV83897QTRRFhgwM53rdTgFO+9Q2BmNSJchE3
	 Jd4259J4Bw3C27wGKReFWRy6QajIzHbybkrHnCDKrP++6JSuCc+jFXD41oS7Emybw8hQS
	 qeePCObyPvcKxCRbTtYpcGFCsGuQ0SqNQPf8GLq8XX5cT6G671IkbZsnGtwL+7cYEq/xO
	 eie2Eu5AVTBv3GLLqR2BPvd/Etfc4YTy8rS3pJ1vyf1lva4PIKK8xyuDPTSbIV6rztxwk
	 uQHIGws6+jae1e8sp4yNOkaCA9CUyRy2xvEfSvKBjbyeD0+yVVyED4SwyvBoqEU/iUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4NfHPeE8/oqmaTJjJouIKx9eXh50kfZQAe9In08lH8M=;
	b=O8wI6RlN4AYaiUE7taazdjwKAUje2fXN6u8b3o9CsmMhpbqXAO2fKrEaIjM+azLdpy68
	 whLWLIKSLr3C6sn2DIJiR+KIZTKcsz3Grt2jA2mLudIAGrtH+wj96xNuZc/0Pz05RcFz7
	 P3d9WzXQdZ7Q/Azl6i54pE6ZCDrzjzmTD+Iq2jfB2aqr5VGKQdkFEwCNYzF2H30HIShfc
	 1u7811qcvto0EvI2NoVodO3lSK+AdqFUUqb1+RXx5MdIY7V0Bk5VT2Q9K6NakyO0N0T5b
	 3sDnFDtgtF+gL2mayOA4m+pktbDlCTl4wwLBkA9sGCX6Jy/eDbD6wZiErvUNT/S75Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPcnWWfp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E8B606A322
	for <linux-embedded@vger.kernel.org>; Wed,  2 Dec 2026 23:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPcnWWfp
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4efdc8c20so83445017b3.1
        for <linux-embedded@vger.kernel.org>; Wed, 02 Dec 2026 15:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254974; cv=none;
        d=google.com; s=arc-20260327;
        b=EbWK7JmU6Zo9rLSLx5aKmgWZnAG1BtfmrDlNWxofKokuRcPkZl76TJvh/2/EawuOGK
         7o3i5T3aK7BCta3y0nfJmeDd2NshQd1RDAbRGMMaxlNZF6ONC2oKzzP19NMT04GrBQ+F
         GYmCwyGL8bl0WvLJQWD/f81Zo+XzLAfwD5OmUym3nMBipLuX3CD/RO9T4XFVIg/e4g/d
         42QI1GC8e4j+KUXIuB+ZQ1wHo1sb2vFNqNsodFlpg0+zDkErB8xX8yxIvVFaCOpLYz3b
         6zim4ejBu60brJZ4ti1Fu9KbiKfPhsgnX1ZousslWrvRhllcDzgryipUQcDA1hsm6Gb+
         8HFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4NfHPeE8/oqmaTJjJouIKx9eXh50kfZQAe9In08lH8M=;
        fh=91MEEa9/QJ/R3MYdNPA7HZUulpipspghgLGXKdzSzE0=;
        b=TraAIHgB+oxnFXxTeb0yJ8wTLmqZBw2OdGl4T5EBEyF/ytRmZ0X7BAiFH/qA42jxIX
         m1RPwS+y8LZoUS+bs4dm2DF2lfK4kg+OcOfAOb97YNH2BJw5n54tqj8bvqVmDhrcP7a8
         W69BDlG2KhUs7MUUueQ7IlTVyPUZZfG18cZzqIxEZQgE++GVlqWh8YzCIp9S+auBMJYj
         L+R4m7YxHUrbe2mXmTupibmXjc0IMgakwoRvrMkOio36ritxB2E/GanrDr32UdARXAcx
         Dk5gQ+ArvdRKsvZzh2SdlH/8h6xx49kP7QlIduRKTNw550j88eS0DoVAm1MEtYM0X0nD
         8Ytw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254974; x=1796859774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4NfHPeE8/oqmaTJjJouIKx9eXh50kfZQAe9In08lH8M=;
        b=FPcnWWfpnyMUaHm8yTpON/ErQysmQiwiX4TRZ+Q6e4zWoNe5f8sbb3vhqdby0ckuxg
         beZUSUdapvPXyQYFN7BewvEFkBhX7+nXL0NP2BDucnUgGiqX9h0wzOLYKRV5976oZveW
         gfOCj8uAZfMMWlXViWPc3OoHifsSqAf+1Vde98JXn406mUx0ozewbT25kfKMXvrbw9BZ
         DgtiRoF0eoEaDtW/SZJyYA+iDWtPfgKWox+5oDGZzOc9MQOfjvHPtH8MjRXI7I1JkLax
         aX7Wj+siJ6CkTAV+dY3oza6VeuJUjV8bVjmTIv2BGqJoaLv6uIX1iYtKHzB6NtatsGq6
         +rOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254974; x=1796859774;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NfHPeE8/oqmaTJjJouIKx9eXh50kfZQAe9In08lH8M=;
        b=H7AHAS+9Ojj1ROboeFMmbaNfAszzyw36anwzryA+bU/ZNVDPqBADUjrptuiFTfie6b
         OvYV+tkPe8kDCNYR/rScvgfVDmml/2Qj1qG7HtS9avpdMYtQn3N2xhOFosgxwKYT57hp
         8yPqN1wuLtySMRQ79YrU3Yyx8qjVvPzw93JNAobWHvowND+aFp8lbVpweGjupmCc30c9
         ViJ/nyjHl9CNucXV0mMtiSr+XSXfOWHUKJ3MwnCwHK6vAYfMEay/YzMHePBXjiF2WYx5
         FB9OLjiRPEYxwxWdM1YzJLCEWlYtXHYCGhA+/ohA6mInef04mxaEA+pGXP/L9gvzUh9G
         aCaw==
X-Gm-Message-State: APuU4Z/Mn9j4fAu3DpZIM+KQ9urHStRaZMSaOtcua/H/J0VySZDhO3kh
	IPY5ltD5qtL1B9EMIsEEBFd3rNL1YNR4y9JC0ovp0FD0/fGkA90QSsKiIfUZWsInijJIvqiMnKN
	X72YPd/t+gmkYfTELByYUs1iUYNHkb6aCHlHtQA==
X-Gm-Gg: AZFdTZc8IZDaR/RiWVQdwGZ4E3I3AASQs7Ds/diAeYRaCEcCR1AI5qoeQY/VY2KZvyw
	obzSPjWQ0Ivx2I5cLoJ8K9esRdWJIHGwO5MJNW9aM+ySopfo4Sy66y2fV405WPgNFbMEn+hRX6X
	v1pZfUAPfDP9PPgt4n+mTw12+HbbL+df6Bdm+3iJ5B3VntLbVex1ZzbrC5InyMdcYUXFq/KBSZx
	M6n3XcLyFLmu3p/R+7jB3YGoDBebjCpE9q+PrKJGeJwZDzGD5Qz/dY4spbnqCMElkJ427ai0fu8
	5PgT2jgLfgrwEdwbRNQtQGZcvDB2368oEGQN/Q5V/H5FRSpK655tlQ5+bAEO01TBFCkrtf8D7+2
	yrHgePbOfKjgOmXCxMD9mBNeVVBPQExFLDzLdIBW5q/Ln4oX6U4sVSGVqqy3yBBy9YdtXQjYhtf
	jIdvNOdMq265qxyZ84JDYpKvfHJxawg+4rfLasHuJlGQJ3CL1b7dazQWMGXdEaZJe7HGJqJcSFv
	JGUXog0FP/mT5GRe5R5bo6YKSznmJsvPVc6kujDU8rheWUhPxRSGqwDHyDZkSwIvPDxTSIz3ZGo
	IVYU9A==
X-Received: by 2002:a05:690c:3388:b0:8b0:a4c4:1b16 with SMTP id
 00721157ae682-8b520319531mr171179017b3.1.1796254974308; Wed, 02 Dec 2026
 15:42:54 -0800 (PST)
X-Mailing-List: linux-embedded@vger.kernel.org
List-Id: <linux-embedded.vger.kernel.org>
List-Post: <mailto:linux-embedded@vger.kernel.org>
List-Help: <mailto:linux-embedded+help@vger.kernel.org>
List-Subscribe: <mailto:linux-embedded+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-embedded+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-embedded+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJGKYO4BZQd9sCsgnrSJ-wG5aDjM2P5nXJOyhDn=nU1O3+2T8w@mail.gmail.com>
In-Reply-To: <CAJGKYO4BZQd9sCsgnrSJ-wG5aDjM2P5nXJOyhDn=nU1O3+2T8w@mail.gmail.com>
From: "Roberto A. Foglietta" <roberto.foglietta@gmail.com>
Date: Thu, 3 Dec 2026 00:42:15 +0100
X-Gm-Features: Aa3M54qdsOLQO3hs9_sJBq_HblQX_O11mvzGolA35vgHBKU9MzO_35zDnNOJiW4
Message-ID: <CAJGKYO4YZFuG+FKEGHNNxW_ghafpibrNyzejK_HGS2SvbWt0qA@mail.gmail.com>
Subject: Re: [PATCH] unseeded cnrg warning flooding dmesg fix, v2
To: Embedded Linux mailing list <linux-embedded@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, Hardik Garg <hargar@linux.microsoft.com>, 
	Vijayendra Suman <vijayendra.suman@oracle.com>, Jon Hunter <jonathanh@nvidia.com>, 
	Ron Economos <re@w6rz.net>, Brett A C Sheffield <bacs@librecast.net>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Mark Brown <broonie@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 12 May 2026 at 06:11, Roberto A. Foglietta
<roberto.foglietta@gmail.com> wrote:
>
> Hi,
>
> A patch based on 5.15.202, in-line for comments + attachment as patch
>
> Public patch by url / commit for future reference:
>
> https://raw.githubusercontent.com/robang74/uchaosys/
> 4ddd9859582441afe0faf43a227124d8cf579c5c/
> cnfg/bothering-warn_unseeded_randomness-fix.patch
>

PREMISE

I took my time since I wrote this e-mail for two main reasons:

1. I was working on the theoretical part for substantiating the idea
behind uchaosys which is significantly different from what we have
seen before in terms of jitter collection as source of noise because
it includes a minimal Qemu VM machine and related system not for the
sake of the "tiny size" but for isolation (aka 0=C2=B0K VM)  to falsificate
(or to reach the limits) of the null-hypothesis (aka when the entropy
isn't accessible or jittering not observable and the RNG collapses
into a deterministic chaos).

2.In the meantime, I took my time to face the NIST Statistical Test
Suite because I knew since my laboratory of physics that discrete FFT
is a kind of beast, not so easy to tame (and to deal with). The
preliminary test went very well (32GB+ two STS implementations, the
one based on FFTw3 with a deviation marginally down the threshold,
from the weakest engine of that family, the one that does a mixture in
full 32-bit not in 64-bit) with the same code when I was writing the
initial e-mail.

3. I solved the problem of "even" multiplication constant that tables
(read as a ring of bytes) were posing. Tables that have been
introduced to work-around the limit of the "magic" constants that
affect the old-but-gold Murmur3 hash (and family). Using tables to
skip "magic constant" in order to provide an analytical proof of {
uniformity, collisions, etc. } properties isn't very new (others
people did, already). The novelty stays in using a buffer like a ring
-- which introduces the even issue -- instead of a table of purposely
generated constants (or alike) and if(even(const)) const ~=3D const has
also skipped because it collides prematurely with others values.

About point 3, we know that every "shortcut" we take (aka a ring made
out of simplicity) costs an overhead in computation (the effort
multiplicates and translates somewhere else). Usually, but not this
time [1] and the code also shows that the idea of using even constants
isn't a joke despite it can be presented like it would be a joke
(after all, aslo SSHole for a short time was presented like a joke 'A'
for 257 times). After all, I am writing in the right ML, just for fun,
right?

SHOW YOUR CODE

After such a long premise, which introduced some code, I need to push
for "the little I know and for the little I can understand" that a
patch for early initialisation of the entropy pool to avoid warning
printk/s and the bottleneck of initialisation (sub-systems that
generates entropy by their activities need randomness for a secure
initialisation and this is a kind of dilemma like who appears first
between eggs or chickens).

A patch for early initialisation has been provided by Jason A.
Donenfeld in late 2022, based on trusted CPU -- Gosh, it is itchy
pronouncing "trusted CPU" or "boot loader" because everyone wishing to
control a system targets those two parts in their wet dreams. Nothing
more than a "trust cpu" or a "trust boot" can hammer a system! --
Anyway, if the CPU isn't "trustable" in that terms since 6.1 the early
initialisation takes place [4], in a way or another.

Despite this great effort and achievement, the itchy question of
"entropy" isn't totally dismissed. Personally, I choose to work on
5.15 because it is the major LTS release before the 6.1 in a way that
I can test my results in a kernel that is widespread and potentially
could be, for the law of the market utility, the one more keen to
adopt unmerged patched or customisations (which aren't rare in
embedded or industrial systems).

Actually, the practical novelty is that uChaos RNG have a reasonable
chance to pass also the official the NIST tests. There is also a good
chance that the rework of the hash (already implemented and tested but
not extensively, thus under #if 0 branch) which managed to beat
RNG_test, NIST-based assess, NIST-based sts, can be seen as an
even-safe cyclic-ring scrambling-constants hash, possibly murmur4, and
receive a proof of valuable properties, maintaining the simplicity and
the speed we love it has already.

NOTES & REFERENCES

In these notes, there aren't links, but references ;-)

- [1] github.com/robang74/uchaosys/blob/v074/kdev/uchaos_dev.h#L268
- [2] github.com/robang74/uchaosys/blob/v074/jokes/mm3h-some-interesting-pr=
oprierties.png
- [3] https://lkml.iu.edu/2209.3/03853.html
- [4] https://git.zx2c4.com/linux-dev/commit/drivers/char/random.c?id=3Df62=
384995e4cb7703e5295779c44135c5311770d

Best regards, R-
