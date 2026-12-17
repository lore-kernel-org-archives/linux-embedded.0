Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496855;
	b=Qw96v72V0sVgOTTd4ywxvwVBXHcKGVoKrn6rv8+du5UOvIcz7qe4C02KPsGP+PEgL6mh
	 lzoQeREtfA+/l5xqGRnVKy+PLgrYNyWcukbre8ZVgktTxDoe/29UE8StKIfLsfM0TXlm8
	 8EOuq+0eZ1i6o8wTQ3JlCrwpf+lq+UsOSFlC9T1973R2hWPgmmF5sRQKeDcHy7BAhhOWI
	 4hDvP3y9OKOogxM5XpuQxlQB0XnpetvzogXoz1NNcaXIysfhVO79z1N8680P49eIhOTEM
	 5lKu1cVWeJUsXJnvkYYb2xUY7VpyERX1Ffhrg7MhKLXQ2Vv6s7ODZnIkLVLfibVHlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
	b=rOmtSk+vvyglkkhckX+c4Dfnf/Ws28drBVUylJzgxv3vb1Yw+8kh9qlq/wmVJZWhv4do
	 /7bhcsk1ZUHgp2A0a+UIFBKa7OEDnS7Js6VzB/9vjxNvUAYv+v3yWu7y7nVktckG3ANgN
	 /Mckm7+0M0bjG5G2jlO/3ePsEgQzFOe9iMO5lWAxe3crD/nbOejPcqt75PKmlmL8GNGlD
	 HyA91CFVVEkEwLyCgKTt2mmFUBD/TRMxu0hj8ZrVg5Q8IwKKC3G6ygzXVSXQKgBUn4pXv
	 yvBjUYRNcXXVfhDE0lV22QQsDuLNP90DQMigKjpR3XuXsQvr/4h7Wx83mH4EOXYY9kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k/2IkIWw";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870B6606A6AF
	for <linux-embedded@vger.kernel.org>; Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870B6606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k/2IkIWw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so6906405e9.1
        for <linux-embedded@vger.kernel.org>; Thu, 17 Dec 2026 00:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496854; x=1798101654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=k/2IkIWwF/T/57VUtymau/ZzTJ1ffx1mQuEvy1zplo8HGBcr8/3MNVfdjQhZJf/Ozm
         t/AXiG33WMcGhhikCwrht+NHOC7Z4fwort81v4D0qbUVTioeXq9eknSGa8/Ovlwa479S
         F64a1tYOX1kshc9dxhzYUoKc5lH9xt/P7LevHbFfUvx9moGqzav2T5cIDi/fMNCQVXGQ
         5A11ZRRl9T31XU+uuthOlUUPGgo2me8O91qUghRiBq4KMpRwntvHkZhdyHZ5HfL5uB2O
         Dbr/H0tVPzKjWZi1MExiQDKQ4o47HjMkouH/YjMkl/67vLOT/v/wQmHmZJU4eS9bJlza
         0bwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496854; x=1798101654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+z2ACkxImmGcPXwkhMCcgSCt6oRaPAtHWOWgGmHuXq8=;
        b=CgaJoMY7GbFQIDaxvsLiI4Sc+b1VytlcnoiV8NO4dHS8l6JfbnezDGIHq3SLIn1yY4
         DLBB4cP1d5YQ40/esFW/ruPbRmDQ4uIhGDrvM02K7jsLMhnfuOMhcWMnVIFOD8nF/9HU
         QSiYyfYTKwpYv3MzyoyiKBx5jrECKuc3l2/ivmKE4DKHNO4Z46iino4KWTUJpRQ0YOJA
         StbfprKJ588DUNtUpgtyXQm1bu4hFbTAoZPqs5Ffvo0qc02K0TfO3XktN8cELVYXlI7u
         HtyyyHHkiJnnToj7qenH8Z6hZgfiuZeTrjBhJUVQ9YzomA6HpYTfsP/f3mcauYQKrpPo
         9qtw==
X-Forwarded-Encrypted: i=1; AL+hErEo3OkjyII5QtqTc/ONLkbbeERKHAmP4pudyZTtttMDKipt7i7TqsmSqF7ux4ynqXhJJrOeMOs0HwSgUyblvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5mbs8zQureCD3LKjWh/0Akac4b5MeqLKkSd+PcgZKWDuz0V/H
	Y81sAqFoqxB8twK2hPINNLIqSpTqAvq1jd/pBegfrO/fBALDbt6mvuoa
X-Gm-Gg: AZFdTZfxVG6TJigZePlS6CZ86yGdKPVeOfv6Aao/Uu9FdFdOP8fdKNHE3bmomK0W3+U
	6pT3u/J5Kkg0AdDnCA2xXQxzbEZxPaF8nU/pJxyRQOUFVdq1l2cc5qWfPHElv8WbCcuBoumqTvE
	D077YETmiluO+JctnPZBWpTjLbYKvRyOdUKcT7CrXZOvrDOLkjiKbH/cliNElmUfMpmIs72V8SA
	9ZK47mBFH5H7Kt775aBxz5rZvucoCbTWz0oREN7lX0NnIxzfwLodC1/gQGHv+JCNNTzXw6ld2ZG
	AeZqGEeK1d4x+RpgZmbAZ95D9qXTFEkrlf6IyEh9nlacqLFbSvsmIL5iCnTcRx/JzqyA2CwJLZa
	tK1tMO+nBOsa2OgQeQqbydS+OY0lV0ySJJeVML2m3pqyjJyhv90NUl7I30buhVlOgLfUPzlaNWt
	NThAbr+u1vTguVYs3sqSGp84OZV25qGpA7SU6m2kQX3hqimidtmq4xD3GSpHq4FnK0idGcXaZQP
	LOAzSu5myxmeQpb0jy1I5yXeyvgBtGgKLh4Ama4r6rjjFq5T92fkAsFPsnu/qcsXcZqPmByOLXY
	usXDEZhpa+danLLGzUM9b2PhKM183IEGJng5+1q09VRJNS2jbtSEje8bQrE3/RihyjTnDaw1WAh
	ZVQ==
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr49563015e9.17.1797496853754;
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6f9bsm10535460f8f.54.2026.12.17.00.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:53 -0800 (PST)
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
Subject: Re: [PATCH v7 4/6] drm: client: add splash client
Date: Thu, 17 Dec 2026 09:40:51 +0100
Message-Id: <20261217084051.4035658-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261116002156.1027726-5-maximpedraza@gmail.com>
References: <20261116002156.1027726-1-maximpedraza@gmail.com> <20261116002156.1027726-5-maximpedraza@gmail.com>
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

Hi Thomas,

before you pick this series up: I found a bug in this patch, and I am
about to send a v8 that fixes it.

If the device is unbound while the firmware request for the BMP is
still pending, drm_splash_client_unregister() waits for fw_done. When
the request fails, the callback queues the work before it completes
fw_done, and the work can run before the second cancel_work_sync().
It then commits the modeset to a device that drm_dev_unplug() is
already tearing down. On virtio-gpu, whose virtqueues are released by
then, a GEM object is left behind and drm_mm_takedown() warns:

  Memory manager not clean during takedown.
  WARNING: drivers/gpu/drm/drm_mm.c:965 at drm_mm_takedown+0x48/0x5c

The fix is small: unregister sets a flag under splash->lock before it
cancels the work, and the work returns early once the flag is set.

v8 also carries the fix for the issue sashiko reported on this patch:
a probe that finds no connectors (an MST hub going away, for example)
leaves the modesets as they were, and the splash set the old mode up
again on a connector that may be gone. The modesets are now switched
off before every probe.

v8 should be out in the next few days, once both fixes have been
through the full test run.

Best regards,
Màxim
