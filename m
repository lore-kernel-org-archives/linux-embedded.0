Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591127;
	b=OuFBIvYBT1g8urlxdxcEjEtocV7VKwcBJvkYMKOiWnplQw/J3hIUVoqE3MpbF2WKToZn
	 oA4yeKhfYx/hLTfo5EbbLiPcXgZviZO4hHYTEZaScVEDc65Gz/hXBTASCEEKRt1Xh//rn
	 2TZbefHP9kv59qkLDxRUwoAPGabUK7rztpMxaRJeZJzhdOwIiT1AbVRNU0Oim9EHWA+8g
	 jG3hg5RuiP3gy7tf9f+E6JZIWaS5dPq42Az/LhfLpoEx5lmOL3UjhwHb7Pr1HDk4zyuaS
	 x/QReFfvkYakMz22NmxBjN96z3cgO8pHYlt2pFow5HzOKRnrjF/0EsTyRe9brIjzCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
	b=5bJ8ijK0ig5y8IHYVnkeUG3B7Aw5ekRzTWMoWFx3Lu56UbEEV+RZ99a7U6ecjd1zrRN7
	 93FmNVJOl4ZCT0q0dM/rM/K2W6bdZ4VCRKShx7b4AJ+7yKgSbxeVvBExqjreBXBLVgSOR
	 1CrUT5N5eIq5bHf3jxUc011oaIosCUiZudbb7rDV6u47PHzJ3iVluEqjQ9nXJwiUA0HXe
	 rh3Jls0geNZlOOX4rOkdUy0NkNNvCjkFUfJTGIok+YizyHLosGZfFYZld6IAh4E3FWMai
	 G8SPrhoTpAN0FxDshuMnuI/0APR462a2qPvydMd9ZWXcQYXWiitXjclhj5dy5KcGjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC255606A687
	for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC255606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDtGGhiN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so331180f8f.1
        for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 02:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591125; x=1798195925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=aDtGGhiNb6m7YNwhLz7KvKXW8/HknGUNLudaY3LpysD+PQYU3axHiQUSaFVRfDBN81
         DVvEqqb+xknlQtxMowYUFsxmqGlCg7eBq5ubJYBqtAvL1LV/41YdaemVR46lfg3up9/p
         WM4bvLMAnafIgKU954NKkyujPjeWrfMBCq0G3wggCZqu5rCpCBuPcOOsgXbsxPtwFN0D
         su1vgf50APPN8CaggGZ9CxICN1UlhS7UfbCalNDUMekdOQV6He5DHQVNEJPz7MIYmwca
         rgunO+DG0WBXivrqOD/rhSC31nkewKTSsQ3skS/0UFD7bLas0j+BijHRUYuMcAmTQ3WP
         pT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591125; x=1798195925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M6HoHkTeVcJIWfMAzqJ94aeV/R3TSw3Z3JZl8kxSXI=;
        b=uqb4g9D7AWLycBPH7GG5VAPfxpOepEMJZIVWPj6j6kstqsw/IRbEkjLBquBhrc/b9g
         ZwTIART0fu3D6H2H2/Je8TgSuuf2K9fo3Q4En0dx29vB1V1KCJYCjmhvl79UuvZIrhLE
         TtCyH9QH0uFaPzP5glxtlWXwzbDLrVQskr1TJORh2w0TRG0GNxz/SKheMiEDxzn0gUxw
         QwmQ+DjoIDj17Vd6v7vdYYIYlduim1tai4VhkN2pyVoDOsBBuw4mmJIpQjpqQ8ME9IKJ
         DpZ0MhkA2F8GvIyfwAS+UsiZ1MTxy0VpSJyfKtAagz7HpUtXM0yUI3HcSHx3UJ/KcJNH
         /F2Q==
X-Forwarded-Encrypted: i=1; AL+hErEslFs+0BJ+SnvUNvkHpYnW/Kvwpl08i5R4CdZdOCQe5d20Vlj+ywlhYvN/MwyCKYimAR5dlndRZajkmn5/Jw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRYVZJHfCsPLqjfEGugf08taUqJ/pHOFC0GZwHUm/tYXMTiZvG
	o3r8eQvJc7WiFog8855oZ4s1uVMpRcJln4t2K4XYmE2p8nPKiXaehvpj
X-Gm-Gg: AZFdTZfDL2tiR5Gqlnu/ZQhmZ1cEkwETSXPDctnWOg1AbPE483rwLDS2jC7RwdSRemO
	TpKTI+jF4HovUIRdRW/TRKkpGHPi6Mob8WYGHS0XEF0WXaqkroHUKR0sgQR3+uCzF+QEhkF7nwW
	8d6a//e2kiE8r8AVHHWeneFWFjB/a2pANyIHvgk0sDMw9gTL7EGaLXRzl5Xm5YVuyU/r1ejGK5i
	vnts+l6Y6a4CvUwFISoKl0D9XpNcvkk2x4W0nw1zg7VQPi+qkOG3i4iAae622et6cTophodyL4c
	x7xbC06iNJgXAoi9/hOl0N3kiHCdQswh2Z5J4ZiUiobiN2/ue0sstjr59hPJjT17I17gfa5vj0Z
	LAvgRE3teOkx3VGIatLHrzB95O8CZq9ji7ZQC25MHknKAjzhnmT1h47xZ8Hzg66zQKGQWPXO2Io
	aCPBytaDvOJ9u0XHobHibxPhb0YyPAsYsOCzGcWC9JJEAQ2bb7oiGITu3i4+ENIEyMpAFn/4Lt+
	Q8bAjHU78Ut5TycbSn5fXurzLFmQJz5LLWvikB5YDX80FQb7LETeVRUhNZd56y0NBaSW+YkeCkC
	d0xTMJ+KPuDMjBCu+qFkeDLeWDe+SOb3zvdOQn+DiqLHC7oGJKnBFJKcu0u692Wg+00nPTtNFNQ
	1Ew==
X-Received: by 2002:a05:6000:4a1a:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eb83cae112mr13118230f8f.10.1797591125107;
        Fri, 18 Dec 2026 02:52:05 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:04 -0800 (PST)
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
Subject: [PATCH v8 1/6] drm/clients: Kconfig: indent DRM_CLIENT_DEFAULT with tabs
Date: Fri, 18 Dec 2026 11:51:55 +0100
Message-Id: <20261218105200.1179158-2-maximpedraza@gmail.com>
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

The body of DRM_CLIENT_DEFAULT is indented with spaces, unlike every
other entry in the file. Use tabs, so that the next client added to the
list does not have to pick one or the other.

No functional change.

Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/Kconfig | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/clients/Kconfig b/drivers/gpu/drm/clients/Kconfig
index 6096c623d9d5..8d8bc37ec9f2 100644
--- a/drivers/gpu/drm/clients/Kconfig
+++ b/drivers/gpu/drm/clients/Kconfig
@@ -114,10 +114,10 @@ config DRM_CLIENT_DEFAULT_LOG
 endchoice
 
 config DRM_CLIENT_DEFAULT
-       string
-       depends on DRM_CLIENT
-       default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
-       default "log" if DRM_CLIENT_DEFAULT_LOG
-       default ""
+	string
+	depends on DRM_CLIENT
+	default "fbdev" if DRM_CLIENT_DEFAULT_FBDEV
+	default "log" if DRM_CLIENT_DEFAULT_LOG
+	default ""
 
 endmenu
-- 
2.39.5

