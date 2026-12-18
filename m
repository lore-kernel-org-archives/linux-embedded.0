Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591136;
	b=WhdDQ5WMgNxoqCGM5AqUg9OI/FJWiFT48AlCRTD3LTlXAy/PJGssKhFFIY3VcSuZ62gO
	 bpPTmhc2ZXvfeNHlUYffaaWlNyiGzjVEOD+pAbO4K/lgoo/JMrZPk6qTREfbSBjkSExEt
	 ttAjBYpoc5iUpxzRdF7e/P5+t78WqBNoiJ2nMxxL/qHHoufuhvVELrI2vFA+y2JzJdMKj
	 9jD1hPnKg+0exha2lOtfR15E9sVplT+QNVscM25u1owbLmPXl5sytuJGZeMoTYNKXtfST
	 ewh7QJTHFR4ZLxRh1fxc9FGicQGL3r+FLWou2YkmWORWnGC0+HsvN55xpmE6FgwUy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
	b=tILp7uIxjZgbZYC5INfvc6dgiI+aiMmJlcz9gZ3A0svF/s2t9TAwW7MZQYDK4GBkBuor
	 T8Mm3F2EbSH7ouEI4tpUswlzc+MOzMh312kwVQZrAydCUOl2MgYQw/Wbt/DjFp2svhpiA
	 TJq6immU9ek5aSBiK5eLz2zO+VSjynH1hubLRwEYHoRkiWAzY9IXPoxJWG2dnGMaYQglL
	 Xw8txbo+gqQOaiw/JnwryeiD8R3AqIiL2PelQb/7f8B5NfArJGLajBWaa8iV4Iy5cyhFN
	 kphU7prEoBZU8rTCpMnBtzqt01YtnfEQt45xTE730kOaaQpL7qm/EhoJ9iUXhFko7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC5A60A2604
	for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 10:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC5A60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05gzRd9z
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so374011f8f.3
        for <linux-embedded@vger.kernel.org>; Fri, 18 Dec 2026 02:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591135; x=1798195935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=05gzRd9zgKVJGaETfgK2nKfjQ0koUXbzMWnx8ohlNwgSe2ihUX4keR5CDCVd5rtmtL
         HA51y+5CrZC8Q1bxvS68O+LwpdF4iNArtBzHN0kaN+ax1b6b2OOI7qAHVDDr28ANxNJz
         GQm6lPMw+cxRrbGMgV8VhAQ3QnmiR3gfg6YNrVHNM0Ui/LrZzQilhwDGB/x43rUnPcBm
         eJKbCHH2UsRtvN5RzoRxyZGJwPz8JB7JBpRF1OPotaF9f7dG+KVWLGUDvM71IFLMV6fj
         DvXo804LFFhmCpheQ7vrSP5xba1TTYW118i1mOqXYVlbfrLbgdA+bLiuJ1SlX2QPX6VD
         NxFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591135; x=1798195935;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLHrxF0K5CQGIEVfR/1SSUvCvyg6s6qRM+2CobOs8xk=;
        b=SOc90clgS2CumRGiX/mpeb0etxLOpRFfRUn5kOszHLHPG70nBZzaqTlOp+cMx6EOYD
         QYzFjtcbDRQ50OCE815inU1t7Eudi3CSGCZ9YcBg3QJ/jMg5f/TLJ/qRK5uRKUmqQ/1x
         bX24CCyR8Vctst+hfTIHJycj0WKYn+bW+QTb6QxLOmn8m5rGrXpaNNtOhY7x6I+d/836
         yLBg8vtpIpJhBAAOqZsL3wHK8uAQ0OHEoacI0Aq3vY+xwiEASqgJk9W/jWd8wkaWgvwD
         8whgJ6a1l1j72VBHKPNYzhOoJxBeVkgqnExVewvYx9I8JPHayHpazC6uRZCaEVXqJ5IL
         LCAw==
X-Forwarded-Encrypted: i=1; AL+hErGjdbcrwV6peBCIJtpO5dPgmKJ65uXjGlGNPwuh6/Fdvm7LJBGj8MSCp7PPP9oFzN+dPD/+MuXHv0P091JYEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpRHrk7pfsUQR9oX/3BPEOUy1tQU4UIzq9SNAGj2CnepwCOyzV
	ebC83JBA2z0Ul+5NT4dhKt3s/ucO28pGpGQ8ggwDmUxTAqIL8Zp6JVQV
X-Gm-Gg: AZFdTZfCbSnCpY8/ySJvDZwpZP84A5dJIn7pnAzjfNotTCElNcXY5wzuNSJRvYnicHS
	GaMHWvDrXjb5fUbmd8tzjnguGV02vdGFJPzfcshMESvCpEcJmxD8pqKvgB+PfXW3wAd7qwN5SgG
	HsqoAPqdCoUcnIa24bkhEupiWi453nquhD642KUZdy+2SmAX/ZlNBUWphzqFmUueU/Rjb6L+o66
	W2yBhk2pclHmLfPu3wqY4VvVfdPgajzf3b3KmzGeA6jvYzHkIpBV48P2EeZHUMayh35Dpd11VJE
	REEC7qN622lgd96aIpqkO0RYAEv1w1bMLlSxbnzWbM6WLceu8nMudRQDGhzr0VRGqb/XiyLIUsM
	IMJ9iuvfPj1OZ8wf3DTcKIYQ5ThSSjy1Lbr2TC4FJycicnIvkmKFNdXroFoxKFvPJedjNWsKzXy
	ES3WJ4yRvx1hN3lKT4NSf0SR4jGDpP4ZZefAE5+BnhVw9mf9rmWKaOwMn4fmP96nH9tHjLBolj1
	Tw7oN27IgG2BHcylxpfzdsGTU9w5XLmEf+P93Oo/DHxBQfg1jbIgwxU3vrqYpjj/MCPnieCkSLj
	KomGtedayUX+9fkoVLU4YYJMkZgDSDQudyhfy9ssa9mbKhueqD6pnRVQw0vMWR/UZC8HhUjaUfX
	eqA==
X-Received: by 2002:a05:6000:1863:b0:4ed:ebf6:5d38 with SMTP id ffacd0b85a97d-4edebf65dd9mr1123402f8f.1.1797591134559;
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:14 -0800 (PST)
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
Subject: [PATCH v8 6/6] drm/client: splash: pick the image source in one place
Date: Fri, 18 Dec 2026 11:52:00 +0100
Message-Id: <20261218105200.1179158-7-maximpedraza@gmail.com>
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

The client chooses between two sources with a boolean: the BGRT if the
firmware left one, otherwise the BMP loaded as firmware. A third one is
coming, and with it an order of preference that a boolean cannot hold.

Name the source in use with an enum, picked once by
drm_splash_pick_source(), and have drm_splash_image_load() switch on
it. No functional change.

v7:
- DRM_SPLASH_SRC_FW for DRM_SPLASH_SRC_BMP: the BGRT is a BMP too

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/clients/drm_splash.c | 46 ++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_splash.c b/drivers/gpu/drm/clients/drm_splash.c
index e90e441c820f..44546c969d1f 100644
--- a/drivers/gpu/drm/clients/drm_splash.c
+++ b/drivers/gpu/drm/clients/drm_splash.c
@@ -39,6 +39,16 @@
  * a static image.
  */
 
+/*
+ * Where the image comes from. drm_splash_pick_source() sets the order of
+ * preference; NONE is zero, so that a new splash starts without a source.
+ */
+enum drm_splash_source {
+	DRM_SPLASH_SRC_NONE,
+	DRM_SPLASH_SRC_BGRT,
+	DRM_SPLASH_SRC_FW,
+};
+
 struct drm_splash_scanout {
 	int id;
 	/* Modesets scanning this buffer out, by position in the list */
@@ -93,7 +103,7 @@ struct drm_splash {
 	const struct firmware *fw;
 	void *map_data;
 
-	bool use_bgrt;
+	enum drm_splash_source src;
 };
 
 static struct drm_splash *client_to_drm_splash(struct drm_client_dev *client)
@@ -441,7 +451,7 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 		return -EINVAL;
 	}
 
-	if (splash->use_bgrt) {
+	if (splash->src == DRM_SPLASH_SRC_BGRT) {
 		x_pad = efi_bgrt_image_offset_x();
 		y_pad = efi_bgrt_image_offset_y();
 
@@ -511,13 +521,31 @@ static int drm_splash_bmp_to_scanout(struct drm_splash *splash,
 static int drm_splash_image_load(struct drm_splash *splash, const u8 **img_data,
 				 size_t *img_data_len)
 {
-	if (splash->use_bgrt)
+	switch (splash->src) {
+	case DRM_SPLASH_SRC_BGRT:
 		return drm_splash_bgrt_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_FW:
+		return drm_splash_fw_load(splash, img_data, img_data_len);
+	case DRM_SPLASH_SRC_NONE:
+		break;
+	}
 
-	if (!IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
-		return -ENOENT;
+	return -ENOENT;
+}
+
+/*
+ * Pick the one source the image will come from: the BGRT is whatever the
+ * firmware shows, and the BMP loaded as firmware is the fallback. With
+ * neither, only the background colour is drawn.
+ */
+static enum drm_splash_source drm_splash_pick_source(struct drm_splash *splash)
+{
+	if (drm_splash_bgrt_available(splash))
+		return DRM_SPLASH_SRC_BGRT;
+	if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW))
+		return DRM_SPLASH_SRC_FW;
 
-	return drm_splash_fw_load(splash, img_data, img_data_len);
+	return DRM_SPLASH_SRC_NONE;
 }
 
 /* At unregister, once nothing else can use the image */
@@ -872,10 +900,10 @@ static void drm_splash_rebuild(struct drm_splash *splash)
 
 	if (!splash->source_picked) {
 		splash->source_picked = true;
-		splash->use_bgrt = drm_splash_bgrt_available(splash);
+		splash->src = drm_splash_pick_source(splash);
 
-		/* If no other image has been loaded, try to load a BMP as firmware */
-		if (IS_ENABLED(CONFIG_DRM_CLIENT_SPLASH_SRC_FW) && !splash->use_bgrt) {
+		/* The BMP loaded as firmware is the only source that arrives later */
+		if (splash->src == DRM_SPLASH_SRC_FW) {
 			ret = drm_splash_fw_request(splash);
 			splash->fw_requested = !ret;
 			if (ret)
-- 
2.39.5

