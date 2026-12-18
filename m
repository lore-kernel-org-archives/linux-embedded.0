Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591135;
	b=syphI5tnYAQmMjFH8IRWpggY4obst5xB/lZXq7zxAeo5pZLyQNhuiUKVsYHUNGJLW0aq
	 KqPqG54Yd3mdRKMSWzxcqo8LOk29a+8ubGj9qHufAbvLc/7y5m4rR4uSXHlI0lqWUnhPF
	 3biGx4PXVMXiqq4HOclMgFUNV6uulruOR2B6Mg/ZruXs4wiQdzA5bLlcmagXC7Iso8IJv
	 WXHwrrc9Z6QB090xkNs3lhPP+V3Aea1CScX/348DxptW5+7kAKvvlj3Imj4dtKPUA+jPF
	 PZXDeGuOSPSnv8TVxqy4xC00F7YVbsn0qos68BSCP1G8OwDl4ZepBuPwNXdDi+sWpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
	b=5SfjKM9i06Ok2UdOp6u4COjK5s1xNVK09EWONI3bZbcJYxvEfV2ko/lb8eln0cFUYLgl
	 wG5tC/ttYHR2aQFo0tlbXoqKYJ6pEqRqlyEGGp7qbqEX0MdltNLmLZ3ieQ/Uy8ZL+rfeM
	 s/dLmYoqE+Bpe2pDLSxiXRGKpNET95xkfQNBTBeh+40VSef+9zT+GwuqHLAC7Ael6xTny
	 OXEmvyVgT0iQHcv30x/wKisIqaRCibYhlSP2ATu/yRAF8QWDblja3ypMs8q8911Pj2Cms
	 sCRlSt1FZYsHhyfSREsw6YzIIVoqPZe9eAImTIRqKjfrKJwZR8hfJHb0tNBsFlV2p5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC86606A681
	for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 10:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC86606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmDBLBnm
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd81927addso14417865e9.2
        for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 02:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591133; x=1798195933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=fmDBLBnmNONyhRjNeiBVoi2bTz58BytpSlm/ph+mfMpxd+ajrVwMHIC8cX1Yj5qH3T
         4zdi34qmE587A5TjQMNZH3qNX2eKPYRDqvXgtWuDtLavaV7IOa3exWMFC+qGUqNILWfk
         N8td9ouoFfOMyfpI3fUQ0UwYQZ9CLrJvrpBTCLTWusUCzFPD+3jZHU+cUU2SxKY0UbB/
         JP537hN5DWF8X6Vj9M7kMKklIGYyYfC+c1l+2wjAHgeKOjP9bSDNkOAI6Z6y7gD9yauX
         dJvXkNMU173d6ISPupY2/uc4YXLmyBjIslXjDmSYCX/8Wwxf9zlGfZfeKaTxd/wetXCS
         8nLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591133; x=1798195933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uREsKIEDczdDVdj720bXK/T41S+3ar5PxkrrHsI/TEM=;
        b=SlgxbRR7avfO4Qd7YZsX59wKVqt3yGM5EhnyKScmPx4ODnyNl1T6dgZzJdpmaHQNd1
         4159CA2lJYFyH6SE1jl5B8onDe6VZc8/Ybl9gkrn5/mdEdvXRJnPPfORR3VqrCQlZrzz
         yJ9VJpPdEySxcIbigNCebfI7/ltNPqCu1Y6cdP9M5424h8Lqqu6io0TTr2CNswGSAH3v
         2STxXBcxSwr2dBS2DuZadxgbvyjZ2z1ZScp+HSudTCNbuouth0kUz1SgsiXO+Q0NUXIp
         LJO8hLdsfvaCFTK1/JsTLQIrR2z0j2WJ+d8q67jpXBZR6+BWYE8qxzU5qBhi8Mqs2tAn
         pu9Q==
X-Forwarded-Encrypted: i=1; AL+hErHi1nQtgPI8Cc30T82zHvLSAMdfqqe/VzY26NZmV9YA01YeSkwcTCxWInwVFYfAyhraRIWvKhcIKB7HjKTf9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEnrY+tVno/0q6ixjoVmXPUebL4RJGAYQHTBjT29KSmWr1wr48/
	smGxNS/Oi95sW22UKeqWwwoAoH55Xlubul9FTiHhHNP6zakEitXR8ELz
X-Gm-Gg: AZFdTZcO55Y3JDTqiQhmSocyROGReDHEkicz+Kf4x8+VBesVBrnBfNmn46j+d2tm085
	zlqhG89mE0CtFnbZc/JaikUP0GgQUpvULlpyuENHQBTUb6NRoTay912IMV6LVX2FurLIdiMCMCT
	f14z+JHMDQ+ZJqc4Ak0/fBNKb7EPd3bjgs8dMZK6cjUKal/KLqjl87xbrJZZIX6/+fGm5NrjmnB
	KuDxslOhqquo+kStNj7tcPNjGTJWMkEcyECHym0wXEty9WUp7Xszs6jlllKOkPGXY1g/+EeNb9Z
	7XLsuH1QphCebs/Vse8ZclvAJAQPJ/URtJ/rk+MdHj7qYGCqYg4qK7QAWAWBR67xBzfdS7Fw/Ya
	MySR5oDTpqum/FecAFixfD/eoiy/zNKVy3USZ7/xdUvjQ6DK9yPXmh38DTZCX5BWb6x6TK8YzMy
	H0a1yDdZzpzRPOUx3VT5JCEvhRw1nzYMrZ3mvN6Bi973UvuYgS2/p1ixfSTmUrmzUX94Wj+E9r0
	562BT9v9ihup6aE7Ej2TiJcWnibMgFpYi/eY2pjYPrPzvB6x/0Qkrkmze6LzS/G9NJx3eYRE9bF
	qpCkm9cd9eiJUt+QL+BYTmgQRBPSfJeHZwR7CrJE+kW6zlt4gn5wzmgzIIr5Rv+LHQdYIkcd2cf
	HsQ==
X-Received: by 2002:a05:600c:4e08:b0:4bd:a137:ec20 with SMTP id 5b1f17b1804b1-4bda5f6a0f7mr25207265e9.26.1797591132725;
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:12 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 5/6] drm: docs: remove bootsplash from TODO
Date: Fri, 18 Dec 2026 11:51:59 +0100
Message-Id: <20261218105200.1179158-6-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-embedded@vger.kernel.org
List-Id: <linux-embedded.vger.kernel.org>
List-Post: <mailto:linux-embedded@vger.kernel.org>
List-Help: <mailto:linux-embedded+help@vger.kernel.org>
List-Subscribe: <mailto:linux-embedded+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-embedded+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-embedded+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Francesco Valla <francesco@valla.it>

Now that a splash client exists, remove the bootsplash task from the
TODO list for the DRM subsystem.

Signed-off-by: Francesco Valla <francesco@valla.it>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 Documentation/gpu/todo.rst | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/Documentation/gpu/todo.rst b/Documentation/gpu/todo.rst
index e6d36f8da086..5e987e18bfcd 100644
--- a/Documentation/gpu/todo.rst
+++ b/Documentation/gpu/todo.rst
@@ -756,23 +756,6 @@ See drivers/gpu/drm/amd/display/TODO for tasks.
 
 Contact: Harry Wentland, Alex Deucher
 
-Bootsplash
-==========
-
-There is support in place now for writing internal DRM clients making it
-possible to pick up the bootsplash work that was rejected because it was written
-for fbdev.
-
-- [v6,8/8] drm/client: Hack: Add bootsplash example
-  https://patchwork.freedesktop.org/patch/306579/
-
-- [RFC PATCH v2 00/13] Kernel based bootsplash
-  https://lore.kernel.org/r/20171213194755.3409-1-mstaudt@suse.de
-
-Contact: Sam Ravnborg
-
-Level: Advanced
-
 Brightness handling on devices with multiple internal panels
 ============================================================
 
-- 
2.39.5

